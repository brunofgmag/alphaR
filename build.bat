@echo off
setlocal

set "CONFIG=%~1"
if "%CONFIG%"=="" set "CONFIG=Release"

set "PLATFORM=%~2"
if "%PLATFORM%"=="" set "PLATFORM=Win32"

set "TOOLSET=%~3"
set "TOOLSET_PROP="
if not "%TOOLSET%"=="" set "TOOLSET_PROP=/p:PlatformToolset=%TOOLSET%"

pushd "%~dp0" || exit /b 1

set "MSBUILD_CMD="
if defined MSBUILD_EXE set "MSBUILD_CMD=%MSBUILD_EXE%"

if not defined MSBUILD_CMD (
    where MSBuild.exe >nul 2>nul
    if not errorlevel 1 set "MSBUILD_CMD=MSBuild.exe"
)

if not defined MSBUILD_CMD (
    set "VSWHERE=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"
    if exist "%VSWHERE%" (
        "%VSWHERE%" -latest -products * -requires Microsoft.Component.MSBuild -find MSBuild\**\Bin\MSBuild.exe > "%TEMP%\alphar-msbuild.txt"
        set /p MSBUILD_CMD=<"%TEMP%\alphar-msbuild.txt"
        del "%TEMP%\alphar-msbuild.txt" >nul 2>nul
    )
)

if not defined MSBUILD_CMD (
    echo MSBuild nao encontrado.
    echo Instale o Visual Studio ou Build Tools com suporte a C++ e execute novamente.
    popd
    exit /b 1
)

echo Building alphaR (%CONFIG%^|%PLATFORM%)...
if not "%TOOLSET%"=="" echo Usando PlatformToolset=%TOOLSET%
"%MSBUILD_CMD%" "alphaR.sln" /m /t:Build /p:Configuration=%CONFIG% /p:Platform=%PLATFORM% %TOOLSET_PROP%
if errorlevel 1 goto :build_failed

echo Copiando DLLs e recursos para bin\%CONFIG%...
robocopy "ext\dll" "bin\%CONFIG%" *.dll >nul
if errorlevel 8 goto :copy_failed

if exist "bin\%CONFIG%\res" rmdir /S /Q "bin\%CONFIG%\res"
mkdir "bin\%CONFIG%\res"
copy /Y "res\Estados.xml" "bin\%CONFIG%\res\Estados.xml" >nul
if errorlevel 1 goto :copy_failed

robocopy "res\imgs" "bin\%CONFIG%\imgs" /MIR >nul
if errorlevel 8 goto :copy_failed

robocopy "res\fonts" "bin\%CONFIG%\fonts" /MIR >nul
if errorlevel 8 goto :copy_failed

robocopy "res\levels" "bin\%CONFIG%\levels" /MIR >nul
if errorlevel 8 goto :copy_failed

echo Build finalizado: bin\%CONFIG%\alphaR.exe
popd
exit /b 0

:build_failed
echo Build falhou.
popd
exit /b 1

:copy_failed
echo Falha ao copiar arquivos de runtime.
popd
exit /b 1

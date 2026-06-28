# alphaR

Jogo de corrida feito em C++ para a disciplina de Programação Orientada a Objetos (POO) no segundo semestre do curso de graduação para Engenharia de Computação em 2014 utilizando a biblioteca SDL.

## Requisitos

- Windows.
- Visual Studio ou Build Tools para Visual Studio com suporte a C++.
- MSBuild disponivel no PATH, na variavel MSBUILD_EXE, ou instalado junto com o Visual Studio.
- Toolset C++ v140 instalado, ou um toolset mais recente informado no script de build.

As dependencias SDL usadas pelo projeto estao versionadas em ext/.

## Como compilar

Na raiz do projeto, execute:

    build.bat

Por padrao, o script compila Release|Win32 usando o PlatformToolset definido em alphaR.vcxproj.

Tambem é possivel informar configuracao e plataforma:

    build.bat Debug Win32
    build.bat Release Win32

Se o Visual Studio instalado nao tiver o toolset v140, informe o toolset disponivel como terceiro argumento, por exemplo:

    build.bat Release Win32 v143
    build.bat Release Win32 v145

O script compila a solucao alphaR.sln e copia as DLLs de ext\dll e os recursos de res para bin\<Configuracao>.

## Como executar

Apos compilar, execute:

    bin\Release\alphaR.exe

Se tiver compilado em Debug, use:

    bin\Debug\alphaR.exe

## Estrutura

- src/: codigo-fonte C++ do jogo.
- res/: imagens, mapas e arquivos XML usados em tempo de execucao.
- ext/: headers, bibliotecas e DLLs das dependencias.
- doc/: documentacao original do projeto.

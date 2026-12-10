# MagicCube3D

![Screenshot](screenshot.png)

**MagicCube3D** é uma aplicação JavaFX para simulação interativa de um Cubo Mágico 3D. Este projeto é desenvolvido para a disciplina de Programação Orientada a Objetos (CCMP0151).

## 🎯 Objetivos

* Oferecer uma ferramenta educacional e lúdica para:
  * Visualizar algoritmos de resolução do cubo.
  * Simular movimentos e estudar padrões.
  * Auxiliar no aprendizado de iniciantes com tutoriais interativos.
  * Servir como substituto digital de cubos físicos.

## ✨ Funcionalidades Essenciais

* Visualização 3D interativa do Cubo Mágico.
* Manipulação básica das faces do cubo.
* Interface gráfica intuitiva.
* Atalhos de teclado para rotação e controle da visualização.
* Música de fundo opcional.

## 🛠️ Tecnologias

* **Java 21**
* **JavaFX (com JavaFX 3D)**
* **Scene Builder**
* **Git/GitHub**

## 📁 Estrutura do Projeto

```
projeto-ccmp0151/
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/univasf/magiccube3d/
│   │   │       ├── MainApp.java                   // Classe com método main, inicia a aplicação
│   │   │       ├── Application.java               // Subclasse de JavaFX Application, define o start()
│   │   │       ├── model/
│   │   │       │   ├── Cube.java                  // Representa o cubo inteiro com suas faces
│   │   │       │   ├── Face.java                  // Representa uma face do cubo (3x3 Facelets)
│   │   │       │   ├── Facelet.java               // Representa um quadrado colorido da face
│   │   │       │   ├── FaceType.java              // Enum com os lados do cubo (UP, DOWN etc.)
│   │   │       ├── controller/
│   │   │       │   └── RubikController.java       // Controlador da interface, manipula eventos e botões
│   │   │       ├── view/
│   │   │       │   ├── CubeView.java
│   │   │       └── util/
│   │   │           ├── AudioConfig.java           // Configura e armazena volume global
│   │   │           ├── ModPlay3.java              // Toca arquivos .mod (música estilo tracker)
│   │   │           ├── MusicPlayer.java           // Gerencia reprodução musical e volume
│   │   │           └── SoundPlayer.java           // Toca efeitos sonoros curtos (ex: cliques)
│   │   └── resources/
│   │       └── com/univasf/magiccube3d/
│   │           ├── view/
│   │           │   └── RubikView.fxml             // Layout da interface em FXML
│   │           ├── styles/
│   │           │   └── style.css                  // Estilo visual (cores, fontes etc.)
│   │           └── music/
│   │               └── *.mod                      // Arquivos de música para fundo do jogo
├── .gitattributes                                 // Define regras de formatação para Git
├── .gitignore                                     // Arquivos e pastas ignoradas pelo Git
├── mvnw                                           // Wrapper para usar Maven localmente
├── mvnw.cmd                                       // Versão Windows do wrapper Maven
├── pom.xml                                        // Configuração do projeto Maven (dependências etc.)
└── README.md                                      // Informações e instruções do projeto
```

## 🚀 Execução

### Como executar

1. Clone o repositório:

   ```bash
   git clone https://github.com/realsnywy/projeto-ccmp0151.git
   cd projeto-ccmp0151
   ```

2. Compile o projeto usando o Maven Wrapper:

   ```bash
   ./mvnw clean install    # Para Linux/macOS
   mvnw.cmd clean install  # Para Windows
   ```

3. Execute a aplicação:

   ```bash
   ./mvnw javafx:run       # Para Linux/macOS
   mvnw.cmd javafx:run     # Para Windows
   ```

4. Você também pode executar a classe principal `com.univasf.magiccube3d.MainApp` diretamente pela sua IDE.

### Instalador para Windows

O instalador `.exe` pode ser gerado em Windows 64-bit ou por meio de um ambiente compatível, como Wine. Instale um JDK 21 x64 (com `jpackage`) e NSIS 3.11 ou mais recente; configure `JAVA_HOME` para o JDK e adicione `makensis.exe` ao `PATH` ou instale o NSIS em `%ProgramFiles(x86)%\NSIS`. Em Wine, o prefixo precisa conter o JDK e NSIS; o script usa `mvn.cmd` se estiver no `PATH`, ou tenta o Maven Wrapper do projeto. O instalador inclui o runtime Java; os usuários não precisam instalar Java.

No PowerShell, na raiz do projeto:

```bat
.\package-windows.cmd
```

O instalador será criado em `build\installer\MagicCube3D-setup.exe`. Esse arquivo pode ser enviado como ativo (asset) de uma release do GitHub. Para instalá-lo, execute-o no Windows e siga as etapas do assistente; o instalador cria atalhos no menu Iniciar e na área de trabalho. O runtime Java 21 é instalado junto com o aplicativo.

### AppImage para Linux

Para criar uma versão Linux x86_64, instale um JDK 21 (com `jpackage`) e o `appimagetool` do AppImageKit, configure `JAVA_HOME` e execute na raiz do projeto:

```bash
./package-linux.sh
```

O arquivo `build/installer/MagicCube3D-x86_64.AppImage` inclui um runtime Java 21 e o ícone do aplicativo. Ele pode ser executado diretamente no Linux (algumas distribuições também precisam do suporte a FUSE):

```bash
chmod +x build/installer/MagicCube3D-x86_64.AppImage
./build/installer/MagicCube3D-x86_64.AppImage
```

Se o sistema não tiver suporte a FUSE, use o modo de extração:

```bash
APPIMAGE_EXTRACT_AND_RUN=1 ./build/installer/MagicCube3D-x86_64.AppImage
```

## ⌨️ Atalhos de Teclado

Você pode controlar o cubo usando os seguintes atalhos de teclado (lembre-se de clicar sobre o cubo para garantir o foco):

### Rotação das faces e centros

| Tecla | Movimento         | Tecla (inversa) | Movimento inverso   |
|-------|-------------------|-----------------|---------------------|
| Q     | Up (U)            | Y               | Up' (U')            |
| W     | Eixo X (E)        | U               | Eixo X' (E')        |
| E     | Down (D)          | I               | Down' (D')          |
| A     | Left (L)          | H               | Left' (L')          |
| S     | Eixo M (M)        | J               | Eixo M' (M')        |
| D     | Right (R)         | K               | Right' (R')         |
| Z     | Front (F)         | B               | Front' (F')         |
| X     | Eixo S (S)        | N               | Eixo S' (S')        |
| C     | Back (B)          | M               | Back' (B')          |

### Outros comandos

| Tecla / Mouse               | Função                              |
|-----------------------------|-------------------------------------|
| Espaço (Space)              | Embaralhar o cubo                   |
| Backspace                   | Resetar o cubo                      |
| R                           | Resetar a câmera                    |
| P                           | Tocar/parar música de fundo         |
| Numpad 8 / 5                | Girar visualização (vertical)       |
| Numpad 4 / 6                | Girar visualização (horizontal)     |
| Numpad 7 / 9                | Girar visualização (eixo Z)         |
| Clique direito + arrastar   | Rotacionar a câmera em torno do cubo|
| Clique do meio + arrastar   | Panorâmica da câmera                |
| Scroll                      | Zoom (aproxima/afasta)              |

**Observação:** Os atalhos funcionam apenas quando o cubo está com o foco (clique sobre o cubo antes de usar o teclado).

---

> Este projeto é de caráter acadêmico e foi desenvolvido exclusivamente para fins educacionais.

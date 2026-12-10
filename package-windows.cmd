@echo off
setlocal

cd /d "%~dp0"
set "PACKAGE_TMP=%TEMP%\MagicCube3D-package"

if not defined JAVA_HOME (
    echo Set JAVA_HOME to a JDK 21 installation.
    exit /b 1
)
if not exist "%JAVA_HOME%\bin\jpackage.exe" (
    echo jpackage was not found under JAVA_HOME.
    exit /b 1
)
"%JAVA_HOME%\bin\javac.exe" -version 2>&1 | findstr /b /c:"javac 21." >nul
if errorlevel 1 (
    echo JAVA_HOME must point to JDK 21.
    exit /b 1
)
set "PATH=%JAVA_HOME%\bin;%PATH%"

where jpackage >nul 2>nul
if errorlevel 1 (
    echo jpackage was not found. Install JDK 21.
    exit /b 1
)
set "MAKENSIS=makensis.exe"
where makensis.exe >nul 2>nul
if errorlevel 1 (
    if exist "%ProgramFiles(x86)%\NSIS\makensis.exe" (
        set "MAKENSIS=%ProgramFiles(x86)%\NSIS\makensis.exe"
    ) else (
        echo makensis.exe was not found. Install NSIS 3.11 or newer and add it to PATH.
        exit /b 1
    )
)

where mvn.cmd >nul 2>nul
if errorlevel 1 (
    call mvnw.cmd clean package
) else (
    call mvn.cmd clean package
)
if errorlevel 1 exit /b %errorlevel%

if not exist build\jpackage-input mkdir build\jpackage-input
copy /Y target\magiccube3d-1.0-SNAPSHOT.jar build\jpackage-input\
if errorlevel 1 exit /b %errorlevel%

if exist "%PACKAGE_TMP%" rmdir /S /Q "%PACKAGE_TMP%"
mkdir "%PACKAGE_TMP%\app-image"
jpackage ^
    --type app-image ^
    --name MagicCube3D ^
    --input build\jpackage-input ^
    --main-jar magiccube3d-1.0-SNAPSHOT.jar ^
    --main-class com.univasf.magiccube3d.PackagedAppLauncher ^
    --icon packaging\windows\magiccube3d.ico ^
    --dest "%PACKAGE_TMP%\app-image"
if errorlevel 1 exit /b %errorlevel%

"%MAKENSIS%" "/DAPP_IMAGE_DIR=%PACKAGE_TMP%\app-image\MagicCube3D" "/DOUTPUT_FILE=%PACKAGE_TMP%\MagicCube3D-setup.exe" package-windows.nsi
if errorlevel 1 exit /b %errorlevel%

if not exist build\installer mkdir build\installer
copy /Y "%PACKAGE_TMP%\MagicCube3D-setup.exe" build\installer\
if errorlevel 1 exit /b %errorlevel%

rmdir /S /Q "%PACKAGE_TMP%"
echo Installer created in build\installer\MagicCube3D-setup.exe.

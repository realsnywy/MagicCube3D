Unicode true
!include "MUI2.nsh"

!ifndef APP_IMAGE_DIR
!define APP_IMAGE_DIR "build\app-image\MagicCube3D"
!endif
!ifndef OUTPUT_FILE
!define OUTPUT_FILE "build\installer\MagicCube3D-setup.exe"
!endif
!define UNINSTALL_KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\MagicCube3D"

Name "MagicCube3D"
OutFile "${OUTPUT_FILE}"
Icon "packaging\windows\magiccube3d.ico"
UninstallIcon "packaging\windows\magiccube3d.ico"
InstallDir "$PROGRAMFILES64\MagicCube3D"
RequestExecutionLevel admin
SetCompressor /SOLID lzma

!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "English"

Section "MagicCube3D"
    SetShellVarContext all
    SetRegView 64
    SetOutPath "$INSTDIR"
    File /r "${APP_IMAGE_DIR}\*"
    CreateDirectory "$SMPROGRAMS\MagicCube3D"
    CreateShortcut "$SMPROGRAMS\MagicCube3D\MagicCube3D.lnk" "$INSTDIR\MagicCube3D.exe"
    CreateShortcut "$DESKTOP\MagicCube3D.lnk" "$INSTDIR\MagicCube3D.exe"
    WriteUninstaller "$INSTDIR\Uninstall.exe"
    CreateShortcut "$SMPROGRAMS\MagicCube3D\Uninstall.lnk" "$INSTDIR\Uninstall.exe"
    WriteRegStr HKLM "${UNINSTALL_KEY}" "DisplayName" "MagicCube3D"
    WriteRegStr HKLM "${UNINSTALL_KEY}" "UninstallString" "$\"$INSTDIR\Uninstall.exe$\""
    WriteRegStr HKLM "${UNINSTALL_KEY}" "DisplayIcon" "$INSTDIR\MagicCube3D.exe"
    WriteRegStr HKLM "${UNINSTALL_KEY}" "InstallLocation" "$INSTDIR"
    WriteRegDWORD HKLM "${UNINSTALL_KEY}" "NoModify" 1
    WriteRegDWORD HKLM "${UNINSTALL_KEY}" "NoRepair" 1
SectionEnd

Section "Uninstall"
    SetShellVarContext all
    SetRegView 64
    DeleteRegKey HKLM "${UNINSTALL_KEY}"
    Delete "$SMPROGRAMS\MagicCube3D\MagicCube3D.lnk"
    Delete "$SMPROGRAMS\MagicCube3D\Uninstall.lnk"
    RMDir "$SMPROGRAMS\MagicCube3D"
    Delete "$DESKTOP\MagicCube3D.lnk"
    Delete "$INSTDIR\Uninstall.exe"
    RMDir /r "$INSTDIR"
SectionEnd

Unicode true
Name "Rain VM"
OutFile "RainVM-Setup.exe"
InstallDir "$LOCALAPPDATA\Programs\RainVM"
RequestExecutionLevel user
Page instfiles
UninstPage uninstConfirm
UninstPage instfiles
!define KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\RainVM"
!define ARGS '-NoProfile -STA -ExecutionPolicy Bypass -WindowStyle Hidden -File "$INSTDIR\RainVM.ps1"'
Section
  SetOutPath "$INSTDIR"
  File "RainVM.ps1"
  WriteUninstaller "$INSTDIR\uninstall.exe"
  CreateShortCut "$DESKTOP\Rain VM.lnk" "$SYSDIR\WindowsPowerShell\v1.0\powershell.exe" '${ARGS}'
  CreateShortCut "$SMPROGRAMS\Rain VM.lnk" "$SYSDIR\WindowsPowerShell\v1.0\powershell.exe" '${ARGS}'
  WriteRegStr HKCU "${KEY}" "DisplayName" "Rain VM"
  WriteRegStr HKCU "${KEY}" "UninstallString" '"$INSTDIR\uninstall.exe"'
SectionEnd
Section "Uninstall"
  Delete "$DESKTOP\Rain VM.lnk"
  Delete "$SMPROGRAMS\Rain VM.lnk"
  Delete "$INSTDIR\RainVM.ps1"
  Delete "$INSTDIR\uninstall.exe"
  RMDir "$INSTDIR"
  DeleteRegKey HKCU "${KEY}"
SectionEnd

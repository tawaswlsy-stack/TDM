; Stop helper processes that may lock bundled binaries during install/uninstall.
; tdm-desktop itself is intentionally not killed here.

!macro NSIS_HOOK_PREINSTALL
  nsExec::ExecToLog 'taskkill /F /IM tdm-host.exe'
  Pop $0
  nsExec::ExecToLog 'taskkill /F /IM tdm-jsbox.exe'
  Pop $0
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  nsExec::ExecToLog 'taskkill /F /IM tdm-host.exe'
  Pop $0
  nsExec::ExecToLog 'taskkill /F /IM tdm-jsbox.exe'
  Pop $0
!macroend

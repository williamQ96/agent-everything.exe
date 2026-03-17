@echo off
set "SCRIPT=%~dp0..\skills\everything-cli\scripts\everything-cli.py"
where py.exe >nul 2>&1
if %ERRORLEVEL% EQU 0 (
  py -3 "%SCRIPT%" %*
) else (
  where python.exe >nul 2>&1
  if %ERRORLEVEL% EQU 0 (
    python "%SCRIPT%" %*
  ) else (
    python3 "%SCRIPT%" %*
  )
)

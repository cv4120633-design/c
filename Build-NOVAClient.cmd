@echo off
setlocal
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\build-windows.ps1"
if errorlevel 1 (
  echo.
  echo NOVA build failed. Read the error above.
  pause
  exit /b 1
)
echo.
echo NOVA installer build completed.
pause

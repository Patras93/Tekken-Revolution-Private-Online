@echo off
setlocal
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Test RPCS3 20161.ps1"
set "rc=%errorlevel%"
echo.
pause
exit /b %rc%

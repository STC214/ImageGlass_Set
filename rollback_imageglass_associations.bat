@echo off
setlocal EnableExtensions
set "HELPER=%~dp0imageglass_userchoice.ps1"
if not exist "%HELPER%" (echo [ERROR] imageglass_userchoice.ps1 is missing.& exit /b 3)
echo Removing ImageGlass Portable per-user registrations...
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%HELPER%" -Mode Rollback -Scope Managed
if errorlevel 1 (echo [ERROR] Failed to restore associations.& exit /b 4)
echo [OK] Previous associations restored and ImageGlass Portable registrations removed.
exit /b 0

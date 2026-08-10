@echo off
setlocal EnableExtensions
chcp 65001 >nul

set "APP=%~dp0ImageGlass.exe"
set "HELPER=%~dp0imageglass_userchoice.ps1"
set "SFTA=%~dp0SFTA.ps1"
set "SCOPE="

if /i "%~1"=="--common" set "SCOPE=Common"
if /i "%~1"=="--all" set "SCOPE=All"
if /i "%~1"=="--dry-run" set "DRYRUN=1"& set "SCOPE=Common"
if /i "%~1"=="--dry-run-all" set "DRYRUN=1"& set "SCOPE=All"
if /i "%~1"=="--verify" set "SCOPE=Auto"& goto :verify
if /i "%~1"=="--no-ui" set "SCOPE=Common"

if not exist "%APP%" (echo [ERROR] ImageGlass.exe is missing.& exit /b 2)
if not exist "%HELPER%" (echo [ERROR] imageglass_userchoice.ps1 is missing.& exit /b 3)
if not exist "%SFTA%" (echo [ERROR] SFTA.ps1 is missing.& exit /b 3)

if not defined SCOPE (
  echo ==================================================
  echo   ImageGlass Portable image associations
  echo ==================================================
  echo   [1] Common image formats ^(16 formats^)
  echo   [2] All image formats supported by ImageGlass
  echo.
  choice /c 12 /n /m "Press 1 or 2: "
  if errorlevel 2 (set "SCOPE=All") else set "SCOPE=Common"
)

for /f "usebackq delims=" %%F in (`powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%HELPER%" -Mode List -Scope "%SCOPE%"`) do set "FORMATS=%%F"
if not defined FORMATS (echo [ERROR] Failed to load image format list.& exit /b 3)

if defined DRYRUN (
  echo [DRY-RUN] Scope: %SCOPE%
  echo [DRY-RUN] Formats: %FORMATS%
  echo [OK] No registry values were changed.
  exit /b 0
)

echo Registering ImageGlass Portable for the current user...
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%HELPER%" -Mode Apply -Scope "%SCOPE%"
if errorlevel 1 (echo [ERROR] Association setup failed.& exit /b 4)

echo.
echo [OK] Scope: %SCOPE%
echo [OK] Formats: %FORMATS%
echo [OK] Win11 UserChoice and ProgID registrations completed.
exit /b 0

:verify
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%HELPER%" -Mode Verify -Scope Auto
exit /b %ERRORLEVEL%

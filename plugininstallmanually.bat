```bat
@echo off
setlocal
title LTSP Automatic Installer - Windows 7
color 0A

echo ========================================================
echo          LTSP AUTOMATIC INSTALLER FOR STEAM
echo ========================================================
echo.

:: 1. Automatically detect Steam installation directory
for /f "tokens=2*" %%A in ('reg query "HKCU\Software\Valve\Steam" /v SteamPath 2^>nul') do set "STEAM_PATH=%%B"

if not defined STEAM_PATH (
    echo [!] Steam installation directory was not detected.
    set /p "STEAM_PATH=Please enter your Steam installation path: "
)

set "STEAM_PATH=%STEAM_PATH:/=\%"

if not exist "%STEAM_PATH%\steam.exe" (
    echo [ERROR] steam.exe was not found!
    pause
    exit /b 1
)

echo [OK] Steam detected at: %STEAM_PATH%
echo.

:: 2. Direct download URLs - bypass GitHub API rate limits
set "PLUGIN_URL=https://github.com/madoiscool/LTSP/releases/download/v2.2/plugin.zip"
set "DLL_URL=https://github.com/madoiscool/LTSP/releases/download/v2.2/winmm.dll"

set "ZIP_FILE=%TEMP%\LTSP_plugin.zip"
set "DLL_FILE=%TEMP%\LTSP_winmm.dll"

echo [*] Downloading LTSP plugin and winmm.dll...

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
 "$ErrorActionPreference='Stop';" ^
 "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12;" ^
 "$ProgressPreference='SilentlyContinue';" ^
 "try {" ^
 " Invoke-WebRequest -Uri '%PLUGIN_URL%' -OutFile '%ZIP_FILE%' -UseBasicParsing;" ^
 " Invoke-WebRequest -Uri '%DLL_URL%' -OutFile '%DLL_FILE%' -UseBasicParsing;" ^
 " if ((Get-Item '%ZIP_FILE%').Length -eq 0) { throw 'plugin.zip is empty'; }" ^
 " if ((Get-Item '%DLL_FILE%').Length -eq 0) { throw 'winmm.dll is empty'; }" ^
 " Write-Host '[OK] Downloads completed successfully!' -ForegroundColor Green;" ^
 "} catch {" ^
 " Write-Host ('[ERROR] Download failed: ' + $_.Exception.Message) -ForegroundColor Red;" ^
 " exit 1;" ^
 "}"

if errorlevel 1 (
    echo [ERROR] Download failed.
    echo Please check your internet connection and download URLs.
    pause
    exit /b 1
)

:: 3. Extract plugin files into Steam directory
echo.
echo [*] Extracting plugin files...

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
 "$ErrorActionPreference='Stop';" ^
 "try {" ^
 " Add-Type -AssemblyName System.IO.Compression.FileSystem;" ^
 " [System.IO.Compression.ZipFile]::ExtractToDirectory('%ZIP_FILE%', '%STEAM_PATH%');" ^
 " Write-Host '[OK] Plugin extraction completed!' -ForegroundColor Green;" ^
 "} catch {" ^
 " Write-Host ('[ERROR] Extraction failed: ' + $_.Exception.Message) -ForegroundColor Red;" ^
 " exit 1;" ^
 "}"

if errorlevel 1 (
    echo [ERROR] Could not extract plugin files.
    pause
    exit /b 1
)

:: 4. Install winmm.dll
echo.
echo [*] Installing winmm.dll...

copy /Y "%DLL_FILE%" "%STEAM_PATH%\winmm.dll" >nul

if errorlevel 1 (
    echo [ERROR] Failed to install winmm.dll.
    pause
    exit /b 1
)

:: 5. Clean up temporary files
del /f /q "%ZIP_FILE%" "%DLL_FILE%" >nul 2>&1

echo.
echo ========================================================
echo          LTSP INSTALLATION COMPLETED!
echo       Please restart Steam to apply the changes.
echo ========================================================
pause
```
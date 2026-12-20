```bat
@echo off
setlocal EnableExtensions
title LTSP Automatic Installer - Windows 7
color 0A

echo ========================================================
echo          LTSP AUTOMATIC INSTALLER FOR STEAM
echo                    Windows 7 Edition
echo ========================================================
echo.

:: 1. Detect Steam installation directory
echo [*] Detecting Steam installation...

for /f "tokens=2*" %%A in ('reg query "HKCU\Software\Valve\Steam" /v SteamPath 2^>nul') do set "STEAM_PATH=%%B"

if not defined STEAM_PATH (
    echo [!] Steam was not detected automatically.
    set /p "STEAM_PATH=Enter your Steam installation path: "
)

set "STEAM_PATH=%STEAM_PATH:/=\%"

if not exist "%STEAM_PATH%\steam.exe" (
    echo [ERROR] steam.exe was not found!
    echo Please check your Steam installation path.
    pause
    exit /b 1
)

echo [OK] Steam detected at: %STEAM_PATH%
echo.

:: 2. Configure download URLs
set "PLUGIN_URL=https://github.com/madoiscool/LTSP/releases/download/v2.2/plugin.zip"
set "DLL_URL=https://github.com/madoiscool/LTSP/releases/download/v2.2/winmm.dll"

set "ZIP_FILE=%TEMP%\LTSP_plugin.zip"
set "DLL_FILE=%TEMP%\LTSP_winmm.dll"

:: 3. Download files using TLS 1.2
echo [*] Downloading LTSP files...
echo [*] Configuring TLS 1.2 compatibility...

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
 "$ErrorActionPreference='Stop';" ^
 "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]3072;" ^
 "$ProgressPreference='SilentlyContinue';" ^
 "try {" ^
 " Write-Host '[*] Downloading plugin.zip...';" ^
 " Invoke-WebRequest -Uri '%PLUGIN_URL%' -OutFile '%ZIP_FILE%' -UseBasicParsing;" ^
 " Write-Host '[*] Downloading winmm.dll...';" ^
 " Invoke-WebRequest -Uri '%DLL_URL%' -OutFile '%DLL_FILE%' -UseBasicParsing;" ^
 " if ((Get-Item '%ZIP_FILE%').Length -eq 0) { throw 'plugin.zip is empty'; }" ^
 " if ((Get-Item '%DLL_FILE%').Length -eq 0) { throw 'winmm.dll is empty'; }" ^
 " Write-Host '[OK] Downloads completed successfully!' -ForegroundColor Green;" ^
 "} catch {" ^
 " Write-Host ('[ERROR] Download failed: ' + $_.Exception.Message) -ForegroundColor Red;" ^
 " exit 1;" ^
 "}"

if errorlevel 1 (
    echo.
    echo [ERROR] Download failed.
    echo Check your internet connection and download URLs.
    pause
    exit /b 1
)

:: 4. Extract plugin archive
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

:: 5. Back up existing winmm.dll
echo.
echo [*] Checking existing winmm.dll...

if exist "%STEAM_PATH%\winmm.dll" (
    echo [!] Existing winmm.dll detected.
    copy /Y "%STEAM_PATH%\winmm.dll" "%STEAM_PATH%\winmm.dll.backup" >nul

    if errorlevel 1 (
        echo [ERROR] Could not back up existing winmm.dll.
        pause
        exit /b 1
    )

    echo [OK] Backup created: winmm.dll.backup
)

:: 6. Install winmm.dll
echo.
echo [*] Installing winmm.dll...

copy /Y "%DLL_FILE%" "%STEAM_PATH%\winmm.dll" >nul

if errorlevel 1 (
    echo [ERROR] Failed to install winmm.dll.
    pause
    exit /b 1
)

echo [OK] winmm.dll installed successfully!

:: 7. Clean temporary files
echo.
echo [*] Cleaning temporary files...

del /f /q "%ZIP_FILE%" "%DLL_FILE%" >nul 2>&1

echo.
echo ========================================================
echo             INSTALLATION COMPLETED!
echo ========================================================
echo.
echo LTSP files have been installed.
echo Please restart Steam to apply the changes.
echo.
echo Thank you for using LTSP Windows 7 Installer!
echo.
pause
```

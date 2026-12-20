
@echo off
setlocal EnableExtensions DisableDelayedExpansion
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
    pause
    exit /b 1
)

echo [OK] Steam detected at: %STEAM_PATH%
echo.

:: 2. Configure URLs and temporary files
set "PLUGIN_URL=https://github.com/madoiscool/LTSP/releases/download/v2.2/plugin.zip"
set "DLL_URL=https://github.com/madoiscool/LTSP/releases/download/v2.2/winmm.dll"

set "WORK_DIR=%TEMP%\LTSP_Installer_%RANDOM%_%RANDOM%"
set "HELPER_CS=%WORK_DIR%\LTSPHelper.cs"
set "HELPER_EXE=%WORK_DIR%\LTSPHelper.exe"
set "ZIP_FILE=%WORK_DIR%\plugin.zip"
set "DLL_FILE=%WORK_DIR%\winmm.dll"

set "FRAMEWORK=%WINDIR%\Microsoft.NET\Framework\v4.0.30319"
set "CSC=%FRAMEWORK%\csc.exe"

mkdir "%WORK_DIR%" 2>nul

if not exist "%WORK_DIR%" (
    echo [ERROR] Cannot create temporary directory.
    pause
    exit /b 1
)

:: 3. Locate .NET Framework compiler
echo [*] Checking .NET Framework compiler...

if not exist "%CSC%" (
    echo [ERROR] .NET Framework C# compiler not found!
    echo Expected location: %CSC%
    pause
    exit /b 1
)

echo [OK] C# compiler found.
echo.

:: 4. Generate C# helper
echo [*] Generating C# download helper...

> "%HELPER_CS%" echo using System;
>> "%HELPER_CS%" echo using System.IO;
>> "%HELPER_CS%" echo using System.Net;
>> "%HELPER_CS%" echo using System.IO.Compression;
>> "%HELPER_CS%" echo.
>> "%HELPER_CS%" echo class LTSPHelper
>> "%HELPER_CS%" echo {
>> "%HELPER_CS%" echo     static int Main(string[] args)
>> "%HELPER_CS%" echo     {
>> "%HELPER_CS%" echo         if (args.Length != 5)
>> "%HELPER_CS%" echo         {
>> "%HELPER_CS%" echo             Console.WriteLine("[ERROR] Invalid arguments.");
>> "%HELPER_CS%" echo             return 1;
>> "%HELPER_CS%" echo         }
>> "%HELPER_CS%" echo.
>> "%HELPER_CS%" echo         try
>> "%HELPER_CS%" echo         {
>> "%HELPER_CS%" echo             ServicePointManager.SecurityProtocol =
>> "%HELPER_CS%" echo                 (SecurityProtocolType)3072;
>> "%HELPER_CS%" echo.
>> "%HELPER_CS%" echo             ServicePointManager.Expect100Continue = false;
>> "%HELPER_CS%" echo.
>> "%HELPER_CS%" echo             using (WebClient client = new WebClient())
>> "%HELPER_CS%" echo             {
>> "%HELPER_CS%" echo                 client.Headers[HttpRequestHeader.UserAgent] =
>> "%HELPER_CS%" echo                     "LTSP-Windows7-Installer/1.0";
>> "%HELPER_CS%" echo.
>> "%HELPER_CS%" echo                 Console.WriteLine("[*] Downloading plugin.zip...");
>> "%HELPER_CS%" echo                 client.DownloadFile(args[0], args[2]);
>> "%HELPER_CS%" echo.
>> "%HELPER_CS%" echo                 Console.WriteLine("[*] Downloading winmm.dll...");
>> "%HELPER_CS%" echo                 client.DownloadFile(args[1], args[4]);
>> "%HELPER_CS%" echo             }
>> "%HELPER_CS%" echo.
>> "%HELPER_CS%" echo             if (new FileInfo(args[2]).Length == 0)
>> "%HELPER_CS%" echo                 throw new Exception("plugin.zip is empty.");
>> "%HELPER_CS%" echo.
>> "%HELPER_CS%" echo             if (new FileInfo(args[4]).Length == 0)
>> "%HELPER_CS%" echo                 throw new Exception("winmm.dll is empty.");
>> "%HELPER_CS%" echo.
>> "%HELPER_CS%" echo             Console.WriteLine("[*] Extracting plugin.zip...");
>> "%HELPER_CS%" echo             ZipFile.ExtractToDirectory(args[2], args[3]);
>> "%HELPER_CS%" echo.
>> "%HELPER_CS%" echo             Console.WriteLine("[OK] Download and extraction completed!");
>> "%HELPER_CS%" echo             return 0;
>> "%HELPER_CS%" echo         }
>> "%HELPER_CS%" echo         catch (Exception ex)
>> "%HELPER_CS%" echo         {
>> "%HELPER_CS%" echo             Console.WriteLine("[ERROR] " + ex.Message);
>> "%HELPER_CS%" echo             return 1;
>> "%HELPER_CS%" echo         }
>> "%HELPER_CS%" echo     }
>> "%HELPER_CS%" echo }

if errorlevel 1 (
    echo [ERROR] Could not generate C# helper.
    pause
    exit /b 1
)

echo [OK] C# helper generated.
echo.

:: 5. Compile helper using .NET Framework 4.8
echo [*] Compiling C# helper...

"%CSC%" /nologo /target:exe /out:"%HELPER_EXE%" /r:"%FRAMEWORK%\System.IO.Compression.dll" /r:"%FRAMEWORK%\System.IO.Compression.FileSystem.dll" "%HELPER_CS%"

if errorlevel 1 (
    echo [ERROR] C# compilation failed.
    pause
    exit /b 1
)

if not exist "%HELPER_EXE%" (
    echo [ERROR] Helper executable was not generated.
    pause
    exit /b 1
)

echo [OK] C# helper compiled successfully!
echo.

:: 6. Download and extract using C# helper
echo [*] Starting TLS 1.2 download engine...
echo.

"%HELPER_EXE%" "%PLUGIN_URL%" "%DLL_URL%" "%ZIP_FILE%" "%STEAM_PATH%" "%DLL_FILE%"

if errorlevel 1 (
    echo.
    echo [ERROR] Download or extraction failed.
    echo Check Windows 7 TLS 1.2 support and internet connection.
    echo Temporary files retained at:
    echo %WORK_DIR%
    pause
    exit /b 1
)

:: 7. Back up existing winmm.dll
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

:: 8. Install winmm.dll
echo.
echo [*] Installing winmm.dll...

copy /Y "%DLL_FILE%" "%STEAM_PATH%\winmm.dll" >nul

if errorlevel 1 (
    echo [ERROR] Failed to install winmm.dll.
    pause
    exit /b 1
)

echo [OK] winmm.dll installed successfully!

:: 9. Clean temporary files
echo.
echo [*] Cleaning temporary files...

del /f /q "%HELPER_CS%" "%HELPER_EXE%" "%ZIP_FILE%" "%DLL_FILE%" >nul 2>&1
rd "%WORK_DIR%" 2>nul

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

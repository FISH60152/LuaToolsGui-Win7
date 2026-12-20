
# LuaToolsGui-Win7

**Unofficial Windows 7 port of LuaToolsGui v1.1.3 using .NET Framework 4.8.**

LuaToolsGui-Win7 is a community-maintained compatibility port intended to bring LuaToolsGui to Windows 7 SP1 and potentially other legacy Windows systems.

The goal of this project is to make LuaToolsGui usable on older Windows installations without requiring the original .NET 8 runtime.

> **Disclaimer:** This is an unofficial community port. It is not affiliated with or endorsed by the original LuaToolsGui developers.

---

## Features

- Ported to **.NET Framework 4.8**.
- Designed for Windows 7 SP1 compatibility.
- Pre-built executable included.
- Required application dependencies included in the release archive.
- Automatic Steam installation directory detection.
- Manual LTSP installation and removal support through a dedicated installer.

---

## System Requirements

### Minimum requirements

- Windows 7 Service Pack 1 (SP1), 64-bit recommended.
- Microsoft .NET Framework 4.8.
- SHA-2 code signing support (KB4474419).
- TLS 1.2 support for secure network connections.

### Recommended components

- Windows 7 update KB3140245 for TLS 1.2 configuration.
- Visual C++ Redistributable 2015–2022, if required by helper tools.
- An active internet connection.

---

## Installation

### 1. Download

Download the latest release archive from:

[LuaToolsGui-Win7 Releases](https://github.com/FISH60152/LuaToolsGui-Win7/releases)

### 2. Extract the archive

Extract the **entire ZIP archive** into a dedicated folder.

Do not copy only `LuaTools.exe`, because the application requires its accompanying dependencies.

### 3. Launch

Run:

`LuaTools.exe`

If Windows reports a missing .NET Framework dependency, install Microsoft .NET Framework 4.8 first.

---

## How to Use

1. Launch `LuaTools.exe`.
2. Wait for the application to finish loading.
3. Navigate to the **Plugins** section to view available plugins.
4. Select the plugin you want to install.
5. Follow the instructions displayed by the application.
6. Reopen LuaToolsGui to check the plugin's installation status.

**Note:** Plugin availability and functionality may depend on Steam, Millennium, external services, and the plugin itself.

---

## Manual LTSP Installation

If automatic LTSP installation fails or you encounter GitHub API rate-limit errors, you can use the included manual installer.

### 1. Download

Download `plugininstallmanually.zip` from the project's release assets.

### 2. Extract

Extract the entire `plugininstallmanually.zip` archive into a folder.

Make sure the following files are in the same directory:

- `LTSP-Manager-Win7.bat`
- `plugin.zip`
- `winmm.dll`

### 3. Install LTSP

1. Run `LTSP-Manager-Win7.bat` (Run as administrator if necessary).
2. Select **[1] Install LTSP**.
3. The installer will close Steam before modifying its files.
4. Wait for the installation to finish. Steam will be launched again afterward.

### 4. Uninstall LTSP

1. Run `LTSP-Manager-Win7.bat` again.
2. Select **[2] Uninstall LTSP**.
3. The installer will close Steam, remove LTSP files, and restore backed-up files when available.
4. Steam will be launched again after the operation.

### 5. Exit

Select **[3] Exit** to close the installer without making changes.

**Important:**
- Do not manually delete the backup files created by the installer before uninstalling LTSP.
- Make sure Steam is not running during installation or removal.
- Keep the original `plugin.zip` and `winmm.dll` files available.

---

## Network Compatibility on Windows 7

Windows 7 may have difficulty connecting to modern HTTPS services because of older TLS defaults and system configurations.

If you encounter SSL or network errors:

1. Install Windows update **KB3140245**.
2. Ensure TLS 1.2 is enabled.
3. Verify that the required Windows networking updates are installed.
4. Check that the system date and time are correct.
5. Restart Windows and try again.

For HTTP 429 errors, consider waiting 15–60 minutes before retrying.

---

## Known Limitations

- GitHub API rate limits may affect automatic plugin installation.
- Some modern plugin functionality may depend on Steam, Millennium, or external components.
- Compatibility with every Windows 7 configuration has not been guaranteed.
- Windows 7 networking and certificate configurations may require additional updates.
- The manual LTSP installer is intended for the LTSP v2.2 package.

---

## Credits

- **Original LuaToolsGui:** madoiscool
- **Windows 7 compatibility port:** FISH60152
- **LTSP plugin distribution:** madoiscool/LTSP
- **Community testing and compatibility work:** LuaToolsGui-Win7 contributors

---

## License and Disclaimer

This project is an unofficial compatibility port.

Please refer to the original LuaToolsGui repository for its original licensing terms. Third-party dependencies and components remain subject to their respective licenses.

Use this software at your own discretion. Always back up important Steam files before modifying the Steam installation directory.

**Made for legacy Windows enthusiasts.**

**FISH60152 | LuaToolsGui-Win7**

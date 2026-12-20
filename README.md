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
- Manual LTSP plugin installation support.
- PowerShell-based download script to avoid GitHub API rate-limit issues.
- Automatic Steam installation directory detection.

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

## Manual LTSP Plugin Installation

### Why is manual installation needed?

When installing plugins through LuaToolsGui, GitHub may return:

`HTTP 429 - Too Many Requests`

This normally indicates that the GitHub API rate limit has been reached for your IP address or network.

Instead of repeatedly requesting the GitHub API, you can download the required LTSP files directly from GitHub Releases.

### Included installer script

This project provides:

`plugininstallmanually.bat`

The script automates the manual LTSP installation process.

### Installation steps

1. Download `plugininstallmanually.bat` from this repository.
2. Make sure Steam is installed on your computer.
3. Close Steam before installing the plugin.
4. Double-click `plugininstallmanually.bat`.
5. If Steam cannot be detected automatically, enter your Steam installation directory when prompted.
6. The script will attempt to download the required files:
   - `plugin.zip`
   - `winmm.dll`
7. The plugin archive will be extracted into your Steam installation directory.
8. The downloaded `winmm.dll` will be copied into the Steam directory.
9. Restart Steam after installation.

### Download source

The installer uses direct GitHub Release asset URLs from:

[LTSP GitHub Releases](https://github.com/madoiscool/LTSP/releases)

Direct downloads are used to avoid unnecessary GitHub API requests.

**Important:** The installer depends on the asset names and release version configured inside the BAT file. If the LTSP release changes its asset names or version, update the URLs in the script accordingly.

### Troubleshooting the manual installer

| Problem | Suggested solution |
|---|---|
| Steam not detected | Enter the correct Steam installation path manually. |
| Download failed | Check the internet connection and release URLs. |
| TLS / SSL error | Verify TLS 1.2 support on Windows 7. |
| Access denied | Run the installer with appropriate permissions. |
| Extraction failed | Check whether the ZIP archive is valid and whether Steam is running. |
| Existing `winmm.dll` | Back up the existing file before replacing it. |

---

## Network Compatibility on Windows 7

Windows 7 may have difficulty connecting to modern HTTPS services because of older TLS defaults and system configurations.

If you encounter SSL or network errors:

1. Install Windows update **KB3140245**.
2. Ensure TLS 1.2 is enabled.
3. Verify that the required Windows networking updates are installed.
4. Restart Windows and try again.

For HTTP 429 errors, consider waiting 15–60 minutes before retrying, or use the manual plugin installer.

---

## Known Limitations

- GitHub API rate limits may affect automatic plugin installation.
- Some modern plugin functionality may depend on Steam, Millennium, or external components.
- Compatibility with every Windows 7 configuration has not been guaranteed.
- Windows 7 networking and certificate configurations may require additional updates.

---

## Project Structure

A typical release package may contain:

```text
LuaToolsGui-Win7/
│
├── LuaTools.exe
├── Required application dependencies
├── README.txt
└── Other runtime files
```

The manual installer is distributed separately in the GitHub repository:

```text
LuaToolsGui-Win7/
└── plugininstallmanually.bat
```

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

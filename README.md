# PORTWATCH-FALKEN-VICTORY-MULTI-BUILD
multi
# PORTWATCH | FALKEN VICTORY UNIVERSAL

**Version 1.4 — Multi-Build Edition**

One universal launcher. Three different engines. Multiple hardware configurations.

Falken Victory Universal brings multiple experimental engines together into one customized Windows launcher, allowing users to select different builds without maintaining multiple independent installations.

## Available Builds

| Engine | Description |
|---|---|
| Falken Victory | Original Falken engine with automatic hardware recommendations. |
| VIctory-LITE Low Memory | Designed for lower-end computers and GPUs with limited VRAM. |
| VIctory-LITE Standard | Standard configuration for systems with more available memory. |
| Darner | Alternative experimental engine with its own rendering configuration. |

All engines are integrated directly into the Universal Launcher.

## 1. System Requirements

- Windows 10 or Windows 11 (64-bit).
- DirectX 12 compatible graphics card with the features required by your selected engine.
- AVX2-compatible processor.
- Updated graphics drivers.
- 16 GB RAM recommended, with 32 GB preferred.
- SSD storage recommended.
- Your own legally obtained, compatible game files.
- Rust and Microsoft Visual Studio C++ Build Tools for compiling engines.

Universal hardware detection does not guarantee compatibility with every graphics card.

## 2. Download the Universal Build

1. Open the GitHub repository:

   https://github.com/bengpenson-dot/PORTWATCH-FALKEN-VICTORY-MULTI-BUILD

2. Click the green **Code** button.
3. Select **Download ZIP**.
4. Extract the entire ZIP to your desktop.
5. Rename the extracted folder to `UniBuild` if desired.

Do not attempt to run the launcher directly from inside the ZIP archive.

## 3. Install Required Build Tools

If you downloaded the source version from GitHub, you may need to compile your selected engine before playing.

Install the following:

- Rust: https://rustup.rs/
- Visual Studio Build Tools: https://visualstudio.microsoft.com/downloads/
- Microsoft Visual C++ Redistributable (x64), if required by your runtime.

When installing Visual Studio Build Tools, select **Desktop development with C++** and include the MSVC compiler and Windows SDK.

Once installed, restart PowerShell and verify Rust using:

```powershell
rustc --version
cargo --version
```

## 4. Open the Universal Launcher

Inside your extracted Universal Build folder, locate:

```text
START-FALKEN-FIXED.cmd
```

Double-click this file to open the launcher.

If the fixed startup file is unavailable, try:

```text
START-FALKEN.cmd
```

The launcher will automatically detect your computer's hardware and recommend suitable graphics settings for the original Falken engine.

## 5. Configure Your Game Files

1. Open the Falken Universal Launcher.
2. Select **Game files** from the sidebar.
3. Click **Browse game**.
4. Locate your compatible game executable.
5. Select the executable.
6. Click **Save game location**.

Your game location is saved locally on your computer. You should not need to select it every time you open the launcher.

Game files are not included in this repository.

## 6. Select Your Engine

Navigate to the **Play** tab and select your preferred engine.

### Falken Victory (Original)

The original Falken engine with integrated hardware detection, graphics configuration, DLSS options and supported frame-generation settings.

### VIctory-LITE (Low Memory)

Recommended as a starting point for lower-memory computers, particularly compatible 4 GB VRAM graphics cards.

This configuration is designed to reduce memory consumption and graphics workload.

### VIctory-LITE (Standard)

An alternative LITE configuration for computers with more available system memory and graphics memory.

### Darner

An independent alternative engine using its own native startup scripts and rendering settings.

Users experiencing compatibility or rendering issues with another engine can try Darner.

## 7. Compile Your Selected Engine

The GitHub source version may not include compiled executables.

For VIctory-LITE or Darner:

1. Select your preferred engine.
2. Click **Build selected engine**.
3. Allow Cargo to compile the engine.
4. Wait until the build console displays a successful completion message.
5. Close the build console.
6. Click **Refresh build status**.

Both VIctory-LITE presets share the same compiled executable.

For the original Falken Victory engine, use the existing build tool under **Build & tools** if its executable is missing.

You generally only need to compile an engine once, unless its source code is updated.

## 8. Configure Graphics Settings

For the original Falken Victory engine, open the **Settings** tab to configure available options.

- Internal rendering resolution.
- Console rendering profile.
- DLSS quality.
- NVIDIA Frame Generation.
- FPS limit.
- Automatic hardware recommendations.

Use **Re-detect PC & Apply Recommended** to restore recommended hardware-specific settings.

Alternative engines use their own native graphics configurations. Not every original Falken graphics setting applies to every engine.

## 9. Launch

1. Return to the **Play** tab.
2. Confirm your selected engine.
3. Confirm your game location.
4. Confirm that the engine has been compiled.
5. Click **Launch Game**.

The first startup may experience shader compilation, longer loading times, temporary graphical issues or stuttering.

Performance varies depending on your hardware and selected engine.

## 10. Switching Between Builds

You do not need to reinstall the Universal Launcher to switch engines.

Simply close the running engine, return to the launcher, select another engine and click **Launch Game**.

If the newly selected engine has never been compiled, use **Build selected engine** first.

Each alternative has its own source directory, compilation target and launcher-managed cache paths. Switching does not overwrite the original Falken executable.

## Supported Hardware

| Graphics Card | Suggested Starting Configuration |
|---|---|
| Compatible 4 GB VRAM GPU | VIctory-LITE Low Memory |
| NVIDIA GTX 16 Series | VIctory-LITE Low Memory |
| NVIDIA RTX 20 Series | VIctory-LITE or Original |
| NVIDIA RTX 30 Series | Original or Darner |
| NVIDIA RTX 40 Series | Original or Darner |
| NVIDIA RTX 50 Series | Original or Darner |
| AMD RX 6000 Series or newer | Test a compatible engine |
| Intel Arc | Experimental compatibility |

These are suggested starting configurations, not guaranteed compatibility results.

## Troubleshooting

### Launcher does not open

- Make sure the entire repository has been extracted.
- Run `START-FALKEN-FIXED.cmd`.
- Confirm that the `FalkenLauncher` directory and its required PowerShell and XAML files exist.

### Missing engine executable

- Select the affected engine.
- Compile it using the appropriate build tool.
- Refresh the build status.

### Cargo is not recognized

Install Rust, restart PowerShell and verify that Cargo is available.

### Compilation fails

Verify that Microsoft Visual Studio C++ Build Tools, MSVC and the Windows SDK are installed.

### Missing DLL files

Consult the selected engine's documentation for required DirectX, NVIDIA or AMD runtime components.

### Black screen or missing textures

- Update your graphics drivers.
- Verify your GPU supports the selected engine's required graphics features.
- Allow initial shader compilation to complete.
- Try a lower rendering configuration.
- Test another engine.

### Low FPS or excessive memory usage

- Try VIctory-LITE Low Memory.
- Reduce rendering resolution where supported.
- Close unnecessary background applications.
- Ensure sufficient SSD pagefile space.

### Reporting Issues

When reporting an issue, please include:

- Selected engine.
- CPU model.
- GPU model.
- VRAM capacity.
- RAM capacity.
- Windows version.
- Graphics driver version.
- Screenshot of the error.
- Relevant console output and logs.

## Project Features

- Universal multi-engine launcher.
- Automatic hardware detection.
- Integrated engine compilation.
- Persistent local launcher settings.
- Multiple graphics configurations.
- Separate alternative engine directories.
- Independent engine selection.
- Falken-themed graphical interface.
- Source-based installation.

## Disclaimer

This project is experimental and remains under development. Crashes, graphical defects, missing features and compatibility limitations may occur.

No game files are provided. Users must supply their own legally obtained and authorized game files.

All original engine developers, contributors, third-party technologies and applicable licenses retain their respective rights.

PORTWATCH and Falken Victory Universal are independent community projects and are not officially affiliated with any game publisher, console manufacturer or graphics hardware manufacturer.

---

**PORTWATCH | FALKEN VICTORY UNIVERSAL**

**MULTI-BUILD EDITION — v1.4**

One launcher. Multiple engines. Your choice.

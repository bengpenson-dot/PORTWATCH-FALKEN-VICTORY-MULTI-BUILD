FALKEN VICTORY UNIVERSAL v1.4 | MULTI-BUILD | WINDOWS x64
=======================================================

START-FALKEN.cmd opens the same Universal WPF launcher, with a new Engine
selection group on Play. Extract the complete package before opening it.
If you already have a working Universal installation, use the PATCH package
inside the folder containing FalkenLauncher, scripts and target. The PATCH does
not include or overwrite the original runtime, or any existing game files.

Engine choices:
  Falken Victory (original)  - original launcher, original hardware detection,
                              per-PC graphics overrides and existing executable.
  VIctory-LITE (low memory)  - supplied Play-4GB-VRAM.cmd; intended for low
                              memory PCs. Auto-selects its 8gb option if
                              detected physical RAM is 8.5 GB or below.
  VIctory-LITE (standard)    - supplied Play-VIctory.cmd; higher-memory preset.
  Darner                    - supplied Play-Darner.cmd.

First use of an alternative:
1. Select the game executable in Game files, using Browse game, and Save.
2. On Play choose the engine. Click Build selected engine (once per engine;
   both LITE choices use the same compiled binary).
3. Rust via rustup and Visual Studio C++ Build Tools with Windows SDK are
   required on the build PC. The supplied rust-toolchain.toml pins its compiler;
   Cargo may need internet access to fetch that compiler and dependencies.
4. Wait for Cargo's [OK] message in the build console, then close the console.
5. Click Refresh build status and Launch Game.
6. If Direct3D runtime or vendor SDK files are needed, follow the selected
   engine's README (Open selected folder). They are not copied from another
   engine. No SDK download is triggered by this integration itself.

Alternates use their native startup settings rather than the original Falken
DLSS / frame generation / FPS controls. Original graphics preferences and
engine selection are saved locally through Save settings, Save game location,
Build, or Launch. Original diagnostics and optional original rebuild remain
under Build & tools. Alternate engine output is in its separate console.

Fixed folders (relative to Falken-Victory):
  Builds\VIctory-LITE\target\release\victory.exe
  Builds\Darner\target\release\darner.exe
Each is compiled into its own target folder. Original runtime is not touched.
The alternative cache/data environment variables point to distinct local paths:
  %LOCALAPPDATA%\FalkenVictoryLauncher\Engines\VIctory-LITE\cache and data
  %LOCALAPPDATA%\FalkenVictoryLauncher\Engines\Darner\cache and data
Native drivers, upstream settings and game saves may have other locations;
this is not a full game-save sandbox. No existing caches or saves are deleted.
Use ordinary Windows paths (spaces are fine); the native CMD launchers cannot
be safely passed paths containing %, &, |, <, >, ^ or double quotes.

The two supplied alternative sources are included unchanged with their credits,
licenses and documentation. They did not contain compiled Windows executables.
The FULL package retains the previously supplied original compiled Victory.
No game files are included. Each user must provide their own authorized files.

Validation: archive layout, XAML XML, named-control bindings, source integrity,
and original binary hash were checked. Windows WPF, Rust MSVC compilation and
actual game startup were not executable in the Linux packaging environment.
Run CHECK-FALKEN-LAUNCHER.cmd on Windows for a PowerShell syntax check and
runtime availability status. It does not build or start the game.

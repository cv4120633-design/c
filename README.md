# NOVA Client — Windows development build 0.1.0

NOVA Client is an independent Windows desktop launcher project. This repository contains a real WPF application foundation, not a web page or a static UI mock-up.

> **Status:** early development build. The source package is available, but the Windows installer has not yet been compiled or tested. This development environment was Linux and had neither the .NET SDK nor network access, so it could not produce a Windows `.exe` here. The included Windows build workflow and PowerShell script are the intended build paths.

## What is implemented in 0.1.0

- Windows WPF desktop application with a dark NOVA interface.
- Hardware inventory using Windows WMI and the Windows memory-status API: processor, graphics adapters, physical RAM, available RAM, Windows build description and free system-drive space.
- Java discovery through `JAVA_HOME` and `PATH`, with runtime-version detection.
- Official Mojang Java release-manifest lookup. The requested default is **Minecraft Java 26.2**; the selector remains dynamic and can choose other releases returned by Mojang.
- Per-instance folders for saves, options, resource packs, screenshots and mods.
- Vanilla game installation using version metadata, official client files, libraries and asset objects. Existing downloads are reused when valid; SHA-1 values supplied by metadata are checked before accepting downloads.
- Offline local-name launch using the Minecraft version metadata and a discovered Java runtime. The local profile is explicitly marked by the UI as offline; this does not perform Microsoft/Xbox authentication or bypass authenticated server requirements.
- Per-instance performance presets that back up an existing `options.txt` before writing the selected settings.
- Read-only diagnostics for Java, free space, instance files and a few common log signatures.
- MSTest unit tests for safe instance naming and conservative RAM allocation.
- Windows x64 publish, Inno Setup installer script and GitHub Actions build workflow.

## Not implemented — do not treat these as available

- Microsoft OAuth, Xbox authentication, Minecraft ownership/entitlement checks, secure account vault or multi-account switching.
- Fabric, Forge, NeoForge or Quilt installation and launch integration.
- Modrinth/CurseForge discovery, dependency resolution, mod conflict detection or mod auto-repair.
- Skin account upload or authenticated skin management.
- In-game HUD, CPS/keystrokes/coordinates modules, FPS overlay, GPU telemetry, 1% lows or benchmark automation.
- Vulkan switching or backend A/B tests. Minecraft itself controls its graphics API option in 26.2.
- Automatic Java runtime downloads.
- Automatic repair/rollback of game files. Diagnostics are read-only in this build.
- Full support for every historical/snapshot version. The first implementation targets Mojang release metadata and Vanilla releases.

No FPS result is guaranteed. The presets lower selected graphics settings; they do not change hardware capability and their effect must be benchmarked on the target PC.

## Requirements to build on Windows

- Windows 10/11 x64.
- .NET 10 SDK (LTS) with Windows Desktop targeting support.
- Inno Setup 6 to produce `NOVAClientSetup.exe`.
- Internet access for NuGet restore and Minecraft metadata/game downloads.

.NET 10 is selected because Microsoft lists it as an active LTS release. Keep it patched.

## Build locally

1. Extract this project folder to a writable location on Windows.
2. Install the .NET 10 SDK and Inno Setup 6.
3. Open PowerShell in the extracted `NOVAClient` folder.
4. Run:

   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\build-windows.ps1
   ```

5. When the build completes, the expected installer path is:

   ```text
   artifacts\installer\NOVAClientSetup.exe
   ```

The script restores packages, runs tests, publishes a self-contained Windows x64 executable and invokes Inno Setup. It stops on the first failed step.

## Build with GitHub Actions

1. Create an empty GitHub repository.
2. Upload the extracted contents of this folder (the `.github` folder must be included at repository root).
3. Open the repository's **Actions** tab and enable workflows when prompted.
4. Run **Build NOVA Client for Windows** using **Run workflow**, or push a commit to `main` / `master`.
5. Open the completed workflow run and download the `NOVAClient-Windows-x64` artifact. It contains the setup EXE and published app EXE.

A green workflow is the first actual Windows compile/test result. Do not describe the installer as tested until the workflow succeeds and the resulting installer has been run on Windows.

## Data locations

- Settings and instances: `%AppData%\NOVA Client\`
- Shared libraries/assets/version JARs: `%LocalAppData%\NOVA Client\shared\`
- Backups: `%AppData%\NOVA Client\backups\`
- NOVA launch logs: `%AppData%\NOVA Client\logs\`

The Inno Setup uninstaller intentionally does not delete the user's NOVA instance data. Back up worlds before manually removing any instance directory.

## Important authentication limitation

The offline local name is suitable only for supported local single-player/testing scenarios. Servers that require an authenticated Microsoft/Minecraft account will reject it. NOVA does not request, save or log Microsoft passwords or tokens because authenticated account support is not part of this build.

## Project map

```text
NOVAClient/
├── .github/workflows/build-windows.yml
├── installer/NOVAClient.iss
├── scripts/build-windows.ps1
├── src/NOVA.Client/
│   ├── MainWindow.xaml(.cs)
│   ├── Models/
│   └── Services/
├── tests/NOVA.Client.Tests/
└── NOVAClient.sln
```

## Legal / attribution

NOVA Client is an independent project and is not affiliated with, endorsed by, or sponsored by Mojang Studios or Microsoft. Minecraft is a trademark of Microsoft/Mojang. Use only legitimate game files and respect Minecraft's terms and the rules of the servers you join.

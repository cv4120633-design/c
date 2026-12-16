# NOVA Client 0.1.0 — Development Test Report

**Report date:** 2026-12-17  
**Environment available for this run:** Linux x86_64 container; no `dotnet`, MSBuild, C# compiler, Inno Setup compiler, Windows runtime or outbound DNS/network access.

## Implemented in source (not yet build-verified)

- WPF main window and application resource definitions.
- Hardware inventory service for Windows WMI / GlobalMemoryStatusEx.
- Java runtime discovery and version check.
- Official Mojang release manifest reader.
- Isolated Vanilla instance directory creation.
- Mojang metadata-driven client/library/native/asset downloader with supplied SHA-1 verification.
- Offline local-profile Java launch argument construction.
- Reversible `options.txt` performance presets.
- Read-only diagnostic scan.
- MSTest source and Windows installer/build automation.

## Tests actually executed in this environment

| Check | Result | Evidence |
|---|---|---|
| Confirmed build tools | NOT AVAILABLE | `dotnet`, `msbuild`, `csc`, `mono` and `ISCC` were not found. |
| Network access to SDK feed | BLOCKED | DNS lookup for `dot.net` failed. |
| XML parse of project / XAML / manifest files | PASS (well-formed XML only) | Python XML parser successfully parsed all 5 XAML/project/manifest files. This is not a WPF compile. |
| C# source bracket/lexical balance check | PASS (limited static check) | Pygments C# lexer found balanced delimiters in all 16 C# files; this is not a compiler. |
| Build workflow YAML parse | PASS (syntax parse only) | PyYAML successfully parsed the workflow file. |
| C# compilation | NOT RUN | Requires .NET 10 SDK and Windows Desktop targeting. |
| MSTest execution | NOT RUN | Requires Windows .NET test runner. |
| EXE publish | NOT RUN | Requires Windows .NET SDK/runtime pack. |
| Inno Setup compilation | NOT RUN | Inno Setup is Windows-only and unavailable. |
| Minecraft 26.2 install/launch | NOT RUN | Requires Windows, network, Java, and game runtime testing. |
| Performance before/after benchmark | NOT RUN | No Windows game process or target hardware available. |

## Known risks requiring Windows validation

1. Minecraft launch metadata changes over time. Validate the full 26.2 metadata arguments, native classifiers, asset index and Java major version on the first Windows run.
2. Some older versions use legacy library metadata or argument forms not covered by the first implementation.
3. The game launcher intentionally supports Vanilla only. Mod loader metadata must not be mixed into this profile.
4. Offline local-profile launch is not Microsoft authentication and is not suitable for servers requiring account authentication.
5. Performance profile effects depend on the GPU, CPU, driver, world and game settings. No FPS number is claimed.
6. This build performs diagnostics only; it does not modify or auto-repair corrupted game files.

## Acceptance state

- **Implemented in source:** early Vanilla launcher foundation, instance manager, hardware scan, performance settings, diagnostics and packaging workflow.
- **Implemented but not fully tested:** all runtime features listed above.
- **Not implemented:** authenticated accounts, mod loaders/mod hub, skins, in-game modules/overlay, benchmark suite, auto-repair and auto-downloading Java runtime.
- **Installer:** NOT GENERATED; NOT TESTED.

# Ev3Emulator v1.0.2

Windows x86 release of the **handouLegend** fork of Ev3Emulator.

v1.0.2 keeps all fixes from v1.0.1 and adds a fix for a false `Error!` prompt when starting a program from the brick's Run Recent screen:

- The firmware checks file existence with `FILENAME(EXIST)` before loading a program. On Windows this check now translates EV3 brick paths such as `../prjs/...` to the emulator's `./lms_os/...` storage, the same mapping already used by `FILE(LOAD_IMAGE)`. Starting the most recently run program from the brick no longer shows a false `Error!` dialog.
- `FILENAME(TOTALSIZE)` uses the same brick path mapping.

Runtime verification: starting the selected Program 5 entry from the brick's Run Recent page launches the program directly without the false `Error!` prompt.

## Download

- Installer: `Ev3Emulator-Setup-1.0.2.exe`
- SHA-256: `21442F0189CBC0050C2460265FC2DB9CB4582C961BDB3DE9007490A2B1F7DD76`
- Source for this release: [v1.0.2 tag](https://github.com/handouLegend/Ev3Emulator/tree/v1.0.2)

## What's included

- False `Error!` fix: firmware file existence and folder-size checks now use the same brick-root path mapping as program loading, so programs started from the brick UI are no longer reported as missing before they run.
- Windows folder deletion fix: EV3 brick folder deletion now uses the Windows directory removal API instead of the UCRT `remove()` function, so empty folders can be removed from the brick file browser.
- Download success prompt fix: the UI download sound now falls back to the `lms_os/sys` resource root when running in the direct-command slot, where no program resource path is set.
- EV3 Lab program download/run fix: program files are transferred in binary mode and the written byte count is tracked, so downloaded programs can be run.
- EV3 Lab Download and Run path fix: EV3 brick paths such as `../prjs/...` are translated to the emulator's `./lms_os/...` storage, so downloaded programs start instead of failing with an empty program image.
- Sound playback reworked to use Windows WinMM with WAV, EV3 RSF and tone support. The EV3 sound volume is honored and a master volume can be configured.
- EV3 VM scheduler fix: removed the 2 ms sleep that limited bytecode execution speed.
- LCD rendering/UI pipeline improvements for higher frame rates.
- Keyboard controls: W/A/S/D movement, Q back, Space center; keys are configurable.
- Zoomed LCD overlay with an opaque enlarged screen and a restore button beside it.
- Settings window with zoom size, master volume and custom key bindings (defaults W/S/A/D/Q/Space). Settings are saved to `%APPDATA%\Ev3Emulator\settings.json`.
- GitHub icon in the title bar opens this fork.
- Windows installer with a selectable install directory, Start Menu shortcut and optional Desktop shortcut.

## Installation

Run `Ev3Emulator-Setup-1.0.2.exe`.

- The default location is `%LOCALAPPDATA%\Programs\Ev3Emulator`.
- The setup wizard keeps the **Select Destination Location** page enabled, so you can install to another folder that your Windows user can write to.
- The installer is per-user and does not require administrator rights for the default location.
- The app is self-contained (win-x86) and includes the .NET 10 runtime; no separate .NET installation is required.
- The installer and executable are not code-signed. Windows SmartScreen may warn about an unrecognized app; choose **More info** → **Still run** only if you trust the source.
- Installing v1.0.2 over v1.0.1 keeps user settings under `%APPDATA%\Ev3Emulator`.

The uninstaller removes the application files and shortcuts. User settings under `%APPDATA%\Ev3Emulator` are kept.

## Requirements

- Windows 10 or later (x86 or x64).
- EV3 communication remains Wi-Fi only; EV3 USB and Bluetooth are not supported by this emulator.

## License and source

This fork is distributed under the GNU General Public License version 2. See `LICENSE`.

Corresponding source code is available at the [v1.0.2 tag](https://github.com/handouLegend/Ev3Emulator/tree/v1.0.2) and in the repository. The installer also installs `LICENSE.txt` and `SOURCE.txt`.

Original project: [CrackAndDie/Ev3Emulator](https://github.com/CrackAndDie/Ev3Emulator).

# Ev3Emulator installer

Build requirements:

- .NET 10 SDK
- Inno Setup 6.7 or newer (`ISCC.exe`)

From the repository root:

```powershell
dotnet publish Ev3Emulator\Ev3Emulator.csproj -c Release -f net10.0 -r win-x86 --self-contained true -o artifacts\publish\win-x86
ISCC.exe installer\Ev3Emulator.iss
```

The installer is written to `artifacts\installer\Ev3Emulator-Setup-1.0.0.exe`.

The installer is per-user by default (`%LOCALAPPDATA%\Programs\Ev3Emulator`) and
keeps the install-directory page enabled so the user can choose another
user-writable location.

The following preprocessor definitions can be overridden on the `ISCC.exe`
command line when building elsewhere:

- `MyAppVersion` (default `1.0.0`)
- `MyAppSource` (default `..\artifacts\publish\win-x86`)
- `MyAppLicense` (default `..\LICENSE`)
- `MyAppIcon` (default `..\Ev3Emulator\Resources\logo.ico`)
- `MyOutputDir` (default `..\artifacts\installer`)

; Ev3Emulator installer script (Inno Setup 6.7+)
; See installer/README.md for build instructions.

#ifndef MyAppVersion
  #define MyAppVersion "1.0.1"
#endif
#define MyAppName "Ev3Emulator"
#define MyAppPublisher "handouLegend"
#define MyAppURL "https://github.com/handouLegend/Ev3Emulator"
#define MyAppExeName "Ev3Emulator.exe"

#ifndef MyAppSource
  #define MyAppSource "..\artifacts\publish\win-x86"
#endif
#ifndef MyAppLicense
  #define MyAppLicense "..\LICENSE"
#endif
#ifndef MyAppIcon
  #define MyAppIcon "..\Ev3Emulator\Resources\logo.ico"
#endif
#ifndef MyOutputDir
  #define MyOutputDir "..\artifacts\installer"
#endif

[Setup]
AppId={{4EEFEB7A-029F-42BB-9F5D-46BE1FF94B7B}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName={#MyAppName} {#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}/releases
AppComments="GPLv2. Original project by CrackAndDie; fork by handouLegend."
AppCopyright="GNU GPL version 2. Original project by CrackAndDie; fork changes by handouLegend."
DefaultDirName={localappdata}\Programs\Ev3Emulator
DefaultGroupName={#MyAppName}
AllowNoIcons=yes
DisableDirPage=no
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
OutputDir={#MyOutputDir}
OutputBaseFilename=Ev3Emulator-Setup-{#MyAppVersion}
SetupIconFile={#MyAppIcon}
UninstallDisplayIcon={app}\{#MyAppExeName}
UninstallDisplayName={#MyAppName} {#MyAppVersion}
LicenseFile={#MyAppLicense}
Compression=lzma2/ultra64
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x86compatible
MinVersion=10.0.17763
VersionInfoVersion=1.0.1.0
VersionInfoProductVersion=1.0.1.0
VersionInfoTextVersion={#MyAppVersion}
VersionInfoProductName={#MyAppName}
VersionInfoCompany={#MyAppPublisher}
VersionInfoDescription=Ev3Emulator installer
CloseApplications=yes
UsePreviousAppDir=yes

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
Source: "{#MyAppSource}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "{#MyAppLicense}"; DestDir: "{app}"; DestName: "LICENSE.txt"; Flags: ignoreversion
Source: "SOURCE.txt"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; WorkingDir: "{app}"
Name: "{autoprograms}\Uninstall {#MyAppName}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; WorkingDir: "{app}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,Ev3Emulator}"; WorkingDir: "{app}"; Flags: nowait postinstall skipifsilent

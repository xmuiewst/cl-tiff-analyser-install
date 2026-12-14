; CL TIFF Analyser installer

#define AppName "CL TIFF Analyser"
#define AppVersion "5.14"
#define AppPublisher "Wang Sentong, Xiamen University"
#define AppURL "https://github.com/xmuiewst/cl-tiff-analyser-install"
#define AppExeName "CL-Analyser.exe"

[Setup]
AppId={{8F3C5A2E-7B14-4D9A-A6E8-2C1F9D4B7E30}
AppName={#AppName}
AppVersion={#AppVersion}
AppVerName={#AppName} {#AppVersion}
AppPublisher={#AppPublisher}
AppPublisherURL={#AppURL}
AppSupportURL={#AppURL}
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
DisableDirPage=no
AllowNoIcons=yes
OutputDir=..\output
OutputBaseFilename=cl_tiff_analyser_setup
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
SetupIconFile=..\assets\app.ico
UninstallDisplayIcon={app}\{#AppExeName}
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
MinVersion=10.0.17763

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional shortcuts:"; Flags: unchecked

[InstallDelete]
; A build from before the rename may share this directory: the AppId is unchanged,
; so Setup upgrades in place and keeps whatever the old version left behind.
Type: files; Name: "{app}\ODEMIS-Analyser.exe"
Type: files; Name: "{app}\odemis_tiff_analyser_setup.exe"
Type: filesandordirs; Name: "{app}\_internal\ODEMIS-Analyser"

[Files]
Source: "..\dist\CL-Analyser\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\{#AppName}"; Filename: "{app}\{#AppExeName}"
Name: "{group}\Uninstall {#AppName}"; Filename: "{uninstallexe}"
Name: "{app}\Uninstall"; Filename: "{uninstallexe}"; IconFilename: "{app}\{#AppExeName}"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\{#AppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#AppExeName}"; Description: "Launch {#AppName}"; Flags: nowait postinstall skipifsilent








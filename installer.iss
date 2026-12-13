; SpoolMedic installer (Inno Setup 6). Build the exe first, then: ISCC installer.iss -> dist\SpoolMedicSetup.exe
#define AppVersion "1.0.0"

[Setup]
AppId={{B23479E1-C628-4717-8466-BC20BF153190}
AppName=SpoolMedic
AppVersion={#AppVersion}
AppPublisher=VARO Industries
AppPublisherURL=https://varo.industries/apps
AppSupportURL=https://varo.industries/tools/spoolmedic
DefaultDirName={localappdata}\Programs\SpoolMedic
DefaultGroupName=SpoolMedic
DisableProgramGroupPage=yes
; Per-user install: no UAC prompt, and the install dir stays writable for the app.
PrivilegesRequired=lowest
OutputDir=dist
OutputBaseFilename=SpoolMedicSetup
SetupIconFile=SpoolMedic.ico
UninstallDisplayIcon={app}\SpoolMedic.exe
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
CloseApplications=force

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "dist\SpoolMedic.exe"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\SpoolMedic"; Filename: "{app}\SpoolMedic.exe"
Name: "{autodesktop}\SpoolMedic"; Filename: "{app}\SpoolMedic.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\SpoolMedic.exe"; Description: "{cm:LaunchProgram,SpoolMedic}"; Flags: nowait postinstall skipifsilent

[UninstallRun]
; Startup is a scheduled task, not a Run key. Deleting it can need admin; failure is harmless.
Filename: "{sys}\schtasks.exe"; Parameters: "/Delete /TN SpoolMedicStartup /F"; Flags: runhidden; RunOnceId: "DelTask"
Filename: "{sys}\taskkill.exe"; Parameters: "/F /IM SpoolMedic.exe"; Flags: runhidden; RunOnceId: "KillSpoolMedic.exe"

#include "branding\varo-branding.iss"

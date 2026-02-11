[Setup]
AppName=DOOM by StormGamesStudios
AppVersion=1.0.3
DefaultDirName={userappdata}\StormGamesStudios\NewGameDir\DOOM
DefaultGroupName=StormGamesStudios
OutputDir=C:\Users\Usuario\Documents\GitHub\doom\output
OutputBaseFilename=DOOM_Launcher_Installer
Compression=lzma
SolidCompression=yes
AppCopyright=Copyright © 2025 StormGamesStudios. All rights reserved.
VersionInfoCompany=StormGamesStudios
AppPublisher=StormGamesStudios
SetupIconFile=doom.ico
VersionInfoVersion=1.0.3.0
DisableDirPage=yes
DisableProgramGroupPage=yes

[Files]
; Archivos del lanzador
Source: "C:\Users\Usuario\Documents\GitHub\doom\dist\installer_updater.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "C:\Users\Usuario\Documents\GitHub\doom\doom.ico"; DestDir: "{app}"; Flags: ignoreversion
Source: "C:\Users\Usuario\Documents\GitHub\doom\doom.png"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
; Acceso directo en el escritorio
; Name: "{userdesktop}\DOOM"; Filename: "{app}\installer_updater.exe"; IconFilename: "{app}\doom.ico"; Comment: "Lanzador de DOOM"; WorkingDir: "{app}"

; Acceso directo en el menú de inicio dentro de la carpeta StormGamesStudios
Name: "{commonprograms}\StormGamesStudios\DOOM"; Filename: "{app}\installer_updater.exe"; IconFilename: "{app}\doom.ico"; Comment: "Lanzador de DOOM"; WorkingDir: "{app}"
Name: "{commonprograms}\StormGamesStudios\Desinstalar DOOM"; Filename: "{uninstallexe}"; IconFilename: "{app}\doom.ico"; Comment: "Desinstalar DOOM"

[Registry]
; Guardar ruta de instalación para poder desinstalar
Root: HKCU; Subkey: "Software\DOOM"; ValueType: string; ValueName: "Install_Dir"; ValueData: "{app}"

[UninstallDelete]
; Eliminar carpeta del appdata y acceso directo
Type: filesandordirs; Name: "{app}"

[Run]
; Ejecutar el lanzador después de la instalación
Filename: "{app}\installer_updater.exe"; Description: "Ejecutar DOOM"; Flags: nowait postinstall skipifsilent

@echo off
setlocal EnableExtensions EnableDelayedExpansion
chcp 65001 >nul
echo ===============================
echo       SUMMIFIC FAST INSTALLER
echo   Optimized installation package v0.2.0
echo ===============================
echo.

REM Check if running as administrator
net session >nul 2>&1
if %errorLevel% NEQ 0 (
    echo ERROR: This installer requires Administrator privileges
    echo Please right-click and select "Run as administrator"
    echo.
    pause
    exit /b 1
)

REM Set installation directory
set "INSTALL_DIR=C:\Program Files\Summific"
set "SOURCE_EXE=%~dp0target\release\summific.exe"
set "SOURCE_ICON=%~dp0icon\favicon.ico"

echo Installing to: %INSTALL_DIR%
echo.

REM Check source files
if not exist "%SOURCE_EXE%" (
    echo ERROR: Source executable not found: %SOURCE_EXE%
    echo Please run 'cargo build --release' first
    pause
    exit /b 1
)

REM Create installation directory
echo Creating installation directory...
if not exist "%INSTALL_DIR%" mkdir "%INSTALL_DIR%"

REM Copy main files quickly
echo Copying application files...
copy "%SOURCE_EXE%" "%INSTALL_DIR%\summific.exe" /Y >nul
if exist "%SOURCE_ICON%" copy "%SOURCE_ICON%" "%INSTALL_DIR%\favicon.ico" /Y >nul
if exist "%~dp0config.txt" copy "%~dp0config.txt" "%INSTALL_DIR%\config.txt" /Y >nul
if exist "%~dp0uninstall.bat" copy "%~dp0uninstall.bat" "%INSTALL_DIR%\uninstall.bat" /Y >nul

REM Create simple sample project directly
echo Creating sample project...
mkdir "%INSTALL_DIR%\sample-project" 2>nul
echo print("Hello, Summific!") > "%INSTALL_DIR%\sample-project\main.py"
echo console.log("Sample JavaScript"); > "%INSTALL_DIR%\sample-project\app.js"
echo fn main() { println!("Sample Rust"); } > "%INSTALL_DIR%\sample-project\main.rs"

REM Add to Programs and Features
echo Registering with Windows...
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Summific" /v "DisplayName" /t REG_SZ /d "Summific - Code Combiner" /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Summific" /v "UninstallString" /t REG_SZ /d "\"%~dp0uninstall.bat\"" /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Summific" /v "InstallLocation" /t REG_SZ /d "%INSTALL_DIR%" /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Summific" /v "Publisher" /t REG_SZ /d "Druk Druking" /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Summific" /v "DisplayVersion" /t REG_SZ /d "0.2.0" /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Summific" /v "DisplayIcon" /t REG_SZ /d "%INSTALL_DIR%\favicon.ico" /f >nul

REM Create Start Menu shortcut
echo Creating Start Menu shortcut...
mkdir "%ProgramData%\Microsoft\Windows\Start Menu\Programs\Summific" 2>nul
powershell -Command "$WshShell = New-Object -comObject WScript.Shell; $Shortcut = $WshShell.CreateShortcut('%ProgramData%\Microsoft\Windows\Start Menu\Programs\Summific\Summific.lnk'); $Shortcut.TargetPath = '%INSTALL_DIR%\summific.exe'; $Shortcut.WorkingDirectory = '%INSTALL_DIR%'; $Shortcut.Description = 'High-performance tool for extracting and organizing source code'; $Shortcut.IconLocation = '%INSTALL_DIR%\favicon.ico'; $Shortcut.Save()" >nul 2>&1

REM Install context menu via registry (fast method)
echo Installing context menu...
reg add "HKEY_CLASSES_ROOT\Directory\shell\Summific" /ve /t REG_SZ /d "Summific folder" /f >nul 2>&1
reg add "HKEY_CLASSES_ROOT\Directory\shell\Summific" /v "Icon" /t REG_SZ /d "%INSTALL_DIR%\favicon.ico" /f >nul 2>&1
reg add "HKEY_CLASSES_ROOT\Directory\shell\Summific\command" /ve /t REG_SZ /d "\"%INSTALL_DIR%\summific.exe\" analyze -D \"%%1\" --progress --open" /f >nul 2>&1

reg add "HKEY_CLASSES_ROOT\Directory\Background\shell\Summific" /ve /t REG_SZ /d "Summific folder" /f >nul 2>&1
reg add "HKEY_CLASSES_ROOT\Directory\Background\shell\Summific" /v "Icon" /t REG_SZ /d "%INSTALL_DIR%\favicon.ico" /f >nul 2>&1
reg add "HKEY_CLASSES_ROOT\Directory\Background\shell\Summific\command" /ve /t REG_SZ /d "\"%INSTALL_DIR%\summific.exe\" analyze -D \"%%V\" --progress --open" /f >nul 2>&1

REM Add Summific ignore list context menu entry
reg add "HKEY_CLASSES_ROOT\Directory\shell\SummificIgnoreList" /ve /t REG_SZ /d "Summific ignore list" /f >nul 2>&1
reg add "HKEY_CLASSES_ROOT\Directory\shell\SummificIgnoreList" /v "Icon" /t REG_SZ /d "%INSTALL_DIR%\favicon.ico" /f >nul 2>&1
reg add "HKEY_CLASSES_ROOT\Directory\shell\SummificIgnoreList\command" /ve /t REG_SZ /d "\"%INSTALL_DIR%\summific.exe\" ignore-list -D \"%%1\" --progress --open" /f >nul 2>&1

reg add "HKEY_CLASSES_ROOT\Directory\Background\shell\SummificIgnoreList" /ve /t REG_SZ /d "Summific ignore list" /f >nul 2>&1
reg add "HKEY_CLASSES_ROOT\Directory\Background\shell\SummificIgnoreList" /v "Icon" /t REG_SZ /d "%INSTALL_DIR%\favicon.ico" /f >nul 2>&1
reg add "HKEY_CLASSES_ROOT\Directory\Background\shell\SummificIgnoreList\command" /ve /t REG_SZ /d "\"%INSTALL_DIR%\summific.exe\" ignore-list -D \"%%V\" --progress --open" /f >nul 2>&1

REM Add to PATH for global access
echo Adding to system PATH...
powershell -NoProfile -Command ^
  "$reg = 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Environment';" ^
  "$install = '%INSTALL_DIR%';" ^
  "$property = Get-ItemProperty -Path $reg -Name Path -ErrorAction SilentlyContinue;" ^
  "$current = if ($property) { $property.Path } else { $null };" ^
  "if ($current) {" ^
  "  $segments = @($current.Split([char]';') | ForEach-Object { $_.Trim() } | Where-Object { $_ });" ^
  "} else {" ^
  "  $segments = @();" ^
  "}" ^
  "if ($segments -contains $install) { exit 2 }" ^
  "$newValue = if ($segments.Count -gt 0) { ($segments + $install) -join ';' } else { $install };" ^
  "if ($property) {" ^
  "  Set-ItemProperty -Path $reg -Name Path -Value $newValue;" ^
  "} else {" ^
  "  New-ItemProperty -Path $reg -Name Path -Value $newValue -PropertyType ExpandString | Out-Null;" ^
  "}" ^
  "[Environment]::SetEnvironmentVariable('PATH', $newValue, 'Machine');" ^
  "exit 0"
set "PS_EXIT=%errorlevel%"
if %PS_EXIT% equ 0 (
    echo PATH updated in registry successfully.
    echo You may need to restart command prompt or log off/log on for changes to take effect.
) else if %PS_EXIT% equ 2 (
    echo Already in PATH.
) else (
    echo Failed to update PATH via PowerShell. Exit code: %PS_EXIT%
)
REM Copy uninstaller
echo Copying uninstaller...
copy "%~dp0uninstall.bat" "%INSTALL_DIR%\uninstall.bat" /Y >nul

echo.
echo ===============================  
echo        INSTALLATION COMPLETED!
echo ===============================
echo.
echo Summific installed successfully!
echo.
echo Usage:
echo   - Start Menu: Search "Summific"
echo   - Right-click any folder - "Summific folder"
echo   - Command: summific analyze -D "path"
echo.
echo IMPORTANT: You may need to restart your command prompt
echo or log off/log on for the 'summific' command to be available.
echo.
echo Results go to: %%USERPROFILE%%\Summific\
echo Uninstall: Settings - Apps - Summific
echo.
timeout /t 5 /nobreak >nul
echo Installation complete! Press any key to exit...
pause >nul
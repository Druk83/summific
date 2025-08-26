@echo off
chcp 65001 >nul
echo ╔═══════════════════════════════════════╗
echo ║       🚀 SUMMIFIC FAST INSTALLER      ║
echo ║   Optimized installation package      ║
echo ╚═══════════════════════════════════════╝
echo.

REM Check if running as administrator
net session >nul 2>&1
if %errorLevel% NEQ 0 (
    echo ❌ ERROR: This installer requires Administrator privileges
    echo Please right-click and select "Run as administrator"
    echo.
    pause
    exit /b 1
)

REM Set installation directory
set "INSTALL_DIR=C:\Program Files\Summific"
set "SOURCE_EXE=%~dp0target\release\file-harvest.exe"
set "SOURCE_ICON=%~dp0icon\favicon.ico"

echo 📂 Installing to: %INSTALL_DIR%
echo.

REM Check source files
if not exist "%SOURCE_EXE%" (
    echo ❌ ERROR: Source executable not found: %SOURCE_EXE%
    echo Please run 'cargo build --release' first
    pause
    exit /b 1
)

REM Create installation directory
echo 📁 Creating installation directory...
if not exist "%INSTALL_DIR%" mkdir "%INSTALL_DIR%"

REM Copy main files quickly
echo 📋 Copying application files...
copy "%SOURCE_EXE%" "%INSTALL_DIR%\file-harvest.exe" /Y >nul
if exist "%SOURCE_ICON%" copy "%SOURCE_ICON%" "%INSTALL_DIR%\favicon.ico" /Y >nul
if exist "%~dp0config.txt" copy "%~dp0config.txt" "%INSTALL_DIR%\config.txt" /Y >nul

REM Create simple sample project directly
echo 📦 Creating sample project...
mkdir "%INSTALL_DIR%\sample-project" 2>nul
echo print("Hello, Summific!") > "%INSTALL_DIR%\sample-project\main.py"
echo console.log("Sample JavaScript"); > "%INSTALL_DIR%\sample-project\app.js"
echo fn main() { println!("Sample Rust"); } > "%INSTALL_DIR%\sample-project\main.rs"

REM Add to Programs and Features
echo 🗂️  Registering with Windows...
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Summific" /v "DisplayName" /t REG_SZ /d "Summific - Code Combiner" /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Summific" /v "UninstallString" /t REG_SZ /d "\"%INSTALL_DIR%\uninstall.bat\"" /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Summific" /v "InstallLocation" /t REG_SZ /d "%INSTALL_DIR%" /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Summific" /v "Publisher" /t REG_SZ /d "Druk Druking" /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Summific" /v "DisplayVersion" /t REG_SZ /d "0.1.0" /f >nul

REM Create Start Menu shortcut
echo 🎯 Creating Start Menu shortcut...
mkdir "%ProgramData%\Microsoft\Windows\Start Menu\Programs\Summific" 2>nul
powershell -Command "$WshShell = New-Object -comObject WScript.Shell; $Shortcut = $WshShell.CreateShortcut('%ProgramData%\Microsoft\Windows\Start Menu\Programs\Summific\Summific.lnk'); $Shortcut.TargetPath = '%INSTALL_DIR%\file-harvest.exe'; $Shortcut.WorkingDirectory = '%INSTALL_DIR%'; $Shortcut.Description = 'High-performance tool for extracting and organizing source code'; $Shortcut.Save()" >nul 2>&1

REM Install context menu via registry (fast method)
echo 🖱️  Installing context menu...
reg add "HKEY_CLASSES_ROOT\Directory\shell\Summific" /ve /t REG_SZ /d "Combine files with Summific" /f >nul 2>&1
reg add "HKEY_CLASSES_ROOT\Directory\shell\Summific" /v "Icon" /t REG_SZ /d "%INSTALL_DIR%\favicon.ico" /f >nul 2>&1
reg add "HKEY_CLASSES_ROOT\Directory\shell\Summific\command" /ve /t REG_SZ /d "\"%INSTALL_DIR%\file-harvest.exe\" --directory \"%%1\" --progress --open" /f >nul 2>&1

reg add "HKEY_CLASSES_ROOT\Directory\Background\shell\Summific" /ve /t REG_SZ /d "Combine this folder with Summific" /f >nul 2>&1
reg add "HKEY_CLASSES_ROOT\Directory\Background\shell\Summific" /v "Icon" /t REG_SZ /d "%INSTALL_DIR%\favicon.ico" /f >nul 2>&1
reg add "HKEY_CLASSES_ROOT\Directory\Background\shell\Summific\command" /ve /t REG_SZ /d "\"%INSTALL_DIR%\file-harvest.exe\" --directory \"%%V\" --progress --open" /f >nul 2>&1

if %errorLevel% equ 0 (
    echo ✅ Context menu installed successfully
) else (
    echo ⚠️  Context menu installation may have failed
)

REM Create uninstaller
echo 🗑️  Creating uninstaller...
(
echo @echo off
echo echo Removing Summific...
echo reg delete "HKEY_CLASSES_ROOT\Directory\shell\Summific" /f 2^>nul
echo reg delete "HKEY_CLASSES_ROOT\Directory\Background\shell\Summific" /f 2^>nul
echo rd /s /q "%ProgramData%\Microsoft\Windows\Start Menu\Programs\Summific" 2^>nul
echo reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Summific" /f 2^>nul
echo del "%INSTALL_DIR%\file-harvest.exe" 2^>nul
echo del "%INSTALL_DIR%\favicon.ico" 2^>nul
echo del "%INSTALL_DIR%\config.txt" 2^>nul
echo rd /s /q "%INSTALL_DIR%\sample-project" 2^>nul
echo rd "%INSTALL_DIR%" 2^>nul
echo echo ✅ Summific uninstalled
echo pause
) > "%INSTALL_DIR%\uninstall.bat"

echo.
echo ╔═══════════════════════════════════════╗
echo ║        ✅ INSTALLATION COMPLETED!     ║
echo ╚═══════════════════════════════════════╝
echo.
echo 🎉 Summific installed successfully!
echo.
echo 🚀 Usage:
echo   • Start Menu: Search "Summific"
echo   • Right-click any folder → "Combine files with Summific"
echo   • Command: file-harvest --directory "path"
echo.
echo 📂 Results go to: %%USERPROFILE%%\Summific\
echo 🗑️  Uninstall: Settings → Apps → Summific
echo.
timeout /t 3 /nobreak >nul
echo Installation complete! Press any key to exit...
pause >nul

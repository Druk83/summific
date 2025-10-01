@echo off
setlocal
:: Summific uninstaller - preserves %USERPROFILE%\Summific

:: Require Administrator
net session >nul 2>&1
if %errorlevel% NEQ 0 (
    echo ERROR: Administrator privileges required.
    echo Right-click this file and choose "Run as administrator".
    pause
    exit /b 1
)

:: Resolve installation directory
set "INSTALL_DIR=C:\Program Files\Summific"

:: Ensure trailing backslash for proper removal
if "%INSTALL_DIR:~-1%" NEQ "\" set "INSTALL_DIR=%INSTALL_DIR%\"

echo Removing context menu entries...
reg delete "HKEY_CLASSES_ROOT\Directory\shell\Summific" /f 2>nul
reg delete "HKEY_CLASSES_ROOT\Directory\Background\shell\Summific" /f 2>nul
reg delete "HKEY_CLASSES_ROOT\Directory\shell\SummificIgnoreList" /f 2>nul
reg delete "HKEY_CLASSES_ROOT\Directory\Background\shell\SummificIgnoreList" /f 2>nul

echo Removing Start Menu shortcuts...
rd /s /q "%ProgramData%\Microsoft\Windows\Start Menu\Programs\Summific" 2>nul

echo Removing Uninstall entry...
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Summific" /f 2>nul

echo Deleting installed files...
del /f /q "%INSTALL_DIR%summific.exe" 2>nul
del /f /q "%INSTALL_DIR%favicon.ico" 2>nul
del /f /q "%INSTALL_DIR%config.txt" 2>nul
del /f /q "%INSTALL_DIR%uninstall.bat" 2>nul
rd /s /q "%INSTALL_DIR%sample-project" 2>nul

echo Removing installation directory...
rd /s /q "%INSTALL_DIR%" 2>nul

:: Remove from PATH
echo Removing from system PATH...
for /f "tokens=2*" %%a in ('reg query "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Environment" /v Path 2^>nul') do set "CURRENT_PATH=%%b"
if defined CURRENT_PATH (
    setlocal enabledelayedexpansion
    set "NEW_PATH=!CURRENT_PATH!"
    set "NEW_PATH=!NEW_PATH:%INSTALL_DIR:~0,-1%;=!"
    set "NEW_PATH=!NEW_PATH:;%INSTALL_DIR:~0,-1%=!"
    if "!NEW_PATH!" NEQ "!CURRENT_PATH!" (
        reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Environment" /v Path /t REG_EXPAND_SZ /d "!NEW_PATH!" /f >nul
        echo Removed from PATH. You may need to restart command prompt or log off/log on for changes to take effect.
    ) else (
        echo Not found in PATH.
    )
    endlocal
)

:: Final check and message
if exist "%INSTALL_DIR%" (
    echo WARNING: Could not remove installation directory. Please remove manually: %INSTALL_DIR%
) else (
    echo Installation directory removed successfully.
)

echo NOTE: Results folder (%USERPROFILE%\Summific) is preserved.

echo Summific uninstalled.
exit /b 0
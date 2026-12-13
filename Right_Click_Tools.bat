@echo off
setlocal
if /i "%~1"=="copypath" goto :do_copypath
if /i "%~1"=="takeown" goto :do_takeown
title Right Click Tools
set "INST=%LocalAppData%\RightClickTools"
set "C=HKCU\Software\Classes"
set "SELFBAT=%INST%\Right_Click_Tools.bat"

:menu
cls
echo ==========================================
echo            RIGHT CLICK TOOLS
echo ==========================================
echo.
echo  Adds these to your right-click menu:
echo    - Open CMD here
echo    - Open PowerShell here
echo    - Copy Path
echo    - Take Ownership
echo.
echo   [1] Install
echo   [2] Uninstall
echo   [0] Exit
echo.
set "opt="
set /p "opt=Choose an option: "
if "%opt%"=="1" goto :install
if "%opt%"=="2" goto :uninstall
if "%opt%"=="0" exit /b
goto :menu

:install
echo.
echo Installing...
if not exist "%INST%" mkdir "%INST%"
copy /y "%~f0" "%INST%\Right_Click_Tools.bat" >nul 2>&1

reg add "%C%\Directory\Background\shell\RCT_CmdHere" /ve /d "Open CMD here" /f >nul
reg add "%C%\Directory\Background\shell\RCT_CmdHere\command" /ve /d "cmd.exe /s /k pushd \"%%V\"" /f >nul
reg add "%C%\Directory\shell\RCT_CmdHere" /ve /d "Open CMD here" /f >nul
reg add "%C%\Directory\shell\RCT_CmdHere\command" /ve /d "cmd.exe /s /k pushd \"%%1\"" /f >nul

reg add "%C%\Directory\Background\shell\RCT_PsHere" /ve /d "Open PowerShell here" /f >nul
reg add "%C%\Directory\Background\shell\RCT_PsHere\command" /ve /d "powershell.exe -NoExit -Command Set-Location -LiteralPath '%%V'" /f >nul
reg add "%C%\Directory\shell\RCT_PsHere" /ve /d "Open PowerShell here" /f >nul
reg add "%C%\Directory\shell\RCT_PsHere\command" /ve /d "powershell.exe -NoExit -Command Set-Location -LiteralPath '%%1'" /f >nul

reg add "%C%\*\shell\RCT_CopyPath" /ve /d "Copy Path" /f >nul
reg add "%C%\*\shell\RCT_CopyPath\command" /ve /d "\"%SELFBAT%\" copypath \"%%1\"" /f >nul
reg add "%C%\Directory\shell\RCT_CopyPath" /ve /d "Copy Path" /f >nul
reg add "%C%\Directory\shell\RCT_CopyPath\command" /ve /d "\"%SELFBAT%\" copypath \"%%1\"" /f >nul
reg add "%C%\Directory\Background\shell\RCT_CopyPath" /ve /d "Copy Path" /f >nul
reg add "%C%\Directory\Background\shell\RCT_CopyPath\command" /ve /d "\"%SELFBAT%\" copypath \"%%V\"" /f >nul

reg add "%C%\*\shell\RCT_TakeOwn" /ve /d "Take Ownership" /f >nul
reg add "%C%\*\shell\RCT_TakeOwn" /v HasLUAShield /d "" /f >nul
reg add "%C%\*\shell\RCT_TakeOwn\command" /ve /d "\"%SELFBAT%\" takeown \"%%1\"" /f >nul
reg add "%C%\Directory\shell\RCT_TakeOwn" /ve /d "Take Ownership" /f >nul
reg add "%C%\Directory\shell\RCT_TakeOwn" /v HasLUAShield /d "" /f >nul
reg add "%C%\Directory\shell\RCT_TakeOwn\command" /ve /d "\"%SELFBAT%\" takeown \"%%1\"" /f >nul

echo.
echo Done! Right-click any file or folder to see the new options.
echo Windows 11: click "Show more options" (or press Shift+F10) to see them.
echo.
pause
goto :menu

:uninstall
echo.
echo Removing...
reg delete "%C%\Directory\Background\shell\RCT_CmdHere" /f >nul 2>&1
reg delete "%C%\Directory\shell\RCT_CmdHere" /f >nul 2>&1
reg delete "%C%\Directory\Background\shell\RCT_PsHere" /f >nul 2>&1
reg delete "%C%\Directory\shell\RCT_PsHere" /f >nul 2>&1
reg delete "%C%\*\shell\RCT_CopyPath" /f >nul 2>&1
reg delete "%C%\Directory\shell\RCT_CopyPath" /f >nul 2>&1
reg delete "%C%\Directory\Background\shell\RCT_CopyPath" /f >nul 2>&1
reg delete "%C%\*\shell\RCT_TakeOwn" /f >nul 2>&1
reg delete "%C%\Directory\shell\RCT_TakeOwn" /f >nul 2>&1
if exist "%INST%" rd /s /q "%INST%" >nul 2>&1
echo.
echo All right-click items removed.
echo.
pause
goto :menu

:do_copypath
set "RCT_ARG=%~2"
powershell -NoProfile -WindowStyle Hidden -Command "Set-Clipboard -Value $env:RCT_ARG"
exit /b

:do_takeown
net session >nul 2>&1
if %errorlevel% EQU 0 goto :takeown_go
set "RCT_ARG=%~2"
set "RCT_SELF=%~f0"
powershell -NoProfile -Command "Start-Process -FilePath $env:RCT_SELF -ArgumentList 'takeown',([char]34+$env:RCT_ARG+[char]34) -Verb RunAs"
exit /b
:takeown_go
echo Taking ownership of:
echo   %~2
echo.
if exist "%~2\" goto :take_dir
takeown /f "%~2"
icacls "%~2" /grant "%USERNAME%:F"
goto :take_done
:take_dir
takeown /f "%~2" /r /d y
icacls "%~2" /grant "%USERNAME%:F" /t /c
:take_done
echo.
echo Done.
pause
exit /b

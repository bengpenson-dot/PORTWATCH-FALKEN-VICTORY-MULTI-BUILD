@echo off
setlocal DisableDelayedExpansion
cd /d "%~dp0"
set "ROOT=%~dp0Falken-Victory"
call :check
if not errorlevel 1 goto launch
set "ROOT=%~dp0."
call :check
if not errorlevel 1 goto launch
echo [ERROR] No complete Universal launcher found in either location:
echo "%~dp0Falken-Victory\FalkenLauncher"
echo "%~dp0FalkenLauncher"
echo Required: FalkenLauncher.ps1, Main.xaml, HardwareProfile.ps1, AlternateEngine.ps1
pause
exit /b 1
:launch
echo [OK] Using "%ROOT%\FalkenLauncher"
pushd "%ROOT%"
powershell.exe -NoProfile -STA -ExecutionPolicy Bypass -File "%ROOT%\FalkenLauncher\FalkenLauncher.ps1"
set "RC=%ERRORLEVEL%"
popd
if not "%RC%"=="0" pause
exit /b %RC%
:check
for %%F in (FalkenLauncher.ps1 Main.xaml HardwareProfile.ps1 AlternateEngine.ps1) do if not exist "%ROOT%\FalkenLauncher\%%F" exit /b 1
exit /b 0

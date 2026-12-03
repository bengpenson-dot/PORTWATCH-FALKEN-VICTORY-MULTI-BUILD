@echo off
setlocal
cd /d "%~dp0"
echo ===== FALKEN VICTORY UNIVERSAL v1.4 =====
powershell.exe -NoProfile -Command "$failed=$false; foreach($f in @('FalkenLauncher\FalkenLauncher.ps1','FalkenLauncher\AlternateEngine.ps1','FalkenLauncher\HardwareProfile.ps1')) { $t=$null; $e=$null; try { [void][System.Management.Automation.Language.Parser]::ParseFile((Join-Path (Get-Location).Path $f),[ref]$t,[ref]$e); if($e.Count) { $e | ForEach-Object { Write-Host $_.Message -ForegroundColor Red }; $failed=$true } else { Write-Host ('[OK] '+$f) } } catch { Write-Host $_.Exception.Message; $failed=$true } }; try { [void][xml](Get-Content -LiteralPath 'FalkenLauncher\Main.xaml' -Raw -Encoding UTF8); Write-Host '[OK] XAML XML' } catch { Write-Host $_.Exception.Message; $failed=$true }; if($failed){exit 1}"
if errorlevel 1 (echo [FAILED] Launcher syntax verification failed. & pause & exit /b 1)
if exist "target\release\victory.exe" (echo [OK] Original Victory runtime) else (echo [INFO] Original runtime can be selected using Browse Victory.exe)
if exist "Builds\VIctory-LITE\target\release\victory.exe" (echo [OK] VIctory-LITE runtime) else (echo [INFO] VIctory-LITE requires one-time compilation)
if exist "Builds\Darner\target\release\darner.exe" (echo [OK] Darner runtime) else (echo [INFO] Darner requires one-time compilation)
pause

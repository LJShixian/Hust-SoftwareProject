# Build a single-file Windows executable with PyInstaller.
# Usage:  powershell -ExecutionPolicy Bypass -File tools\build_exe.ps1
$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

$python = Join-Path $root ".venv\Scripts\python.exe"
if (-not (Test-Path $python)) {
    throw "找不到虚拟环境：$python。请先执行 python -m venv .venv 与 pip install -r requirements.txt"
}

$pyinstallerArgs = @(
    "-m", "PyInstaller",
    "--noconfirm", "--clean", "--onefile", "--console",
    "--name", "mycc",
    "--add-data", "runtime;runtime",
    "--collect-submodules", "mycc",
    "--hidden-import", "PySide6.QtCore",
    "--hidden-import", "PySide6.QtGui",
    "--hidden-import", "PySide6.QtWidgets",
    "packaging\launcher.py"
)
$ErrorActionPreference = "Continue"
& $python @pyinstallerArgs 2>&1 | Tee-Object -FilePath "build\pyinstaller.log" | Select-Object -Last 5
$ErrorActionPreference = "Stop"

if ($LASTEXITCODE -ne 0) { throw "PyInstaller 构建失败（退出码 $LASTEXITCODE）" }

$exe = Join-Path $root "dist\mycc.exe"
Write-Host ""
Write-Host "构建完成：$exe"
Write-Host ("大小：{0:N1} MB" -f ((Get-Item $exe).Length / 1MB))
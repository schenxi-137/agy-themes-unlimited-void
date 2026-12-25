<#
.SYNOPSIS
    一键在当前用户的桌面生成「Antigravity（无量空处无损启动）」快捷方式。
#>
$vbsPath = Join-Path $PSScriptRoot 'Launch-Antigravity-GojoVoid.vbs'
$desktop = [Environment]::GetFolderPath('Desktop')
$lnkPath = Join-Path $desktop 'Antigravity（无量空处无损启动）.lnk'

$iconExe = $env:ANTIGRAVITY_EXE
if (-not $iconExe) {
    $candidates = @(
        (Join-Path $env:LOCALAPPDATA 'Programs\antigravity\Antigravity.exe'),
        (Join-Path $env:LOCALAPPDATA 'Antigravity\Antigravity.exe'),
        (Join-Path $env:ProgramFiles 'Antigravity\Antigravity.exe')
    )
    $iconExe = $candidates | Where-Object { $_ -and (Test-Path -LiteralPath $_) } | Select-Object -First 1
}

$ws = New-Object -ComObject WScript.Shell
$sc = $ws.CreateShortcut($lnkPath)
$sc.TargetPath = Join-Path $env:SystemRoot 'System32\wscript.exe'
$sc.Arguments = "`"$vbsPath`""
$sc.WorkingDirectory = $PSScriptRoot
$sc.Description = '以 1440x810 无损母版片头启动 Antigravity（配合无量空处 2K 原画主题）'
if ($iconExe -and (Test-Path -LiteralPath $iconExe)) {
    $sc.IconLocation = "$iconExe,0"
}
$sc.Save()

Write-Host "已成功在桌面创建快捷方式：$lnkPath" -ForegroundColor Cyan

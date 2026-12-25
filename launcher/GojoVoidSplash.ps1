param(
    [switch]$PreviewOnly,
    [switch]$Windowed
)

Add-Type -AssemblyName PresentationFramework
Add-Type -AssemblyName PresentationCore
Add-Type -AssemblyName WindowsBase

# 1. Optional .env loader from plugin root (never overwrites explicit system env vars)
$repoRoot = Split-Path -Parent $PSScriptRoot
$dotenvPath = Join-Path $repoRoot '.env'
if (Test-Path -LiteralPath $dotenvPath) {
    Get-Content -LiteralPath $dotenvPath -Encoding UTF8 | ForEach-Object {
        $line = $_.Trim()
        if (-not $line -or $line.StartsWith('#')) { return }
        $idx = $line.IndexOf('=')
        if ($idx -gt 0) {
            $k = $line.Substring(0, $idx).Trim()
            $v = $line.Substring($idx + 1).Trim().Trim('"').Trim("'")
            if ($k -and $v -and -not [Environment]::GetEnvironmentVariable($k)) {
                [Environment]::SetEnvironmentVariable($k, $v, 'Process')
            }
        }
    }
}

# 2. Resolve video & Antigravity executable cleanly via env vars + relative/standard fallbacks
$videoPath = $env:GOJO_SPLASH_VIDEO
if (-not $videoPath) {
    $videoPath = Join-Path $PSScriptRoot 'gojo-void-v25-pure-master.mp4'
}

$appPath = $env:ANTIGRAVITY_EXE
if (-not $appPath) {
    $candidates = @(
        (Join-Path $env:LOCALAPPDATA 'Programs\antigravity\Antigravity.exe'),
        (Join-Path $env:LOCALAPPDATA 'Antigravity\Antigravity.exe'),
        (Join-Path $env:ProgramFiles 'Antigravity\Antigravity.exe')
    )
    $appPath = $candidates | Where-Object { $_ -and (Test-Path -LiteralPath $_) } | Select-Object -First 1
}

if (-not (Test-Path -LiteralPath $videoPath)) {
    if (-not $PreviewOnly -and $appPath -and (Test-Path -LiteralPath $appPath)) {
        Start-Process -FilePath $appPath
    }
    exit 0
}

# Launch Antigravity in the background immediately so it warms up during the 4.2s splash
if (-not $PreviewOnly -and $appPath -and (Test-Path -LiteralPath $appPath)) {
    Start-Process -FilePath $appPath
}

$bgBrush = (New-Object System.Windows.Media.BrushConverter).ConvertFromString('#07090d')
$win = New-Object System.Windows.Window
$win.WindowStyle = 'None'
$win.AllowsTransparency = $false
$win.ResizeMode = 'NoResize'
$win.Topmost = $true
$win.ShowInTaskbar = $false
$win.Background = $bgBrush

if ($Windowed) {
    $sw = [System.Windows.SystemParameters]::PrimaryScreenWidth
    $w = [math]::Round($sw * 0.72)
    $h = [math]::Round($w * 9.0 / 16.0)
    $win.Width = $w
    $win.Height = $h
    $win.WindowStartupLocation = 'CenterScreen'
} else {
    $win.WindowState = 'Maximized'
}

$grid = New-Object System.Windows.Controls.Grid
$grid.Background = $bgBrush

$media = New-Object System.Windows.Controls.MediaElement
$media.LoadedBehavior = 'Manual'
$media.UnloadedBehavior = 'Stop'
$media.Stretch = 'Uniform'
$media.Volume = 0
$media.Source = [Uri]::new($videoPath)
$grid.Children.Add($media) | Out-Null
$win.Content = $grid

$script:closing = $false
$fadeAndClose = {
    if ($script:closing) { return }
    $script:closing = $true
    $anim = New-Object System.Windows.Media.Animation.DoubleAnimation
    $anim.From = $media.Opacity
    $anim.To = 0.0
    $anim.Duration = [System.Windows.Duration]::new([TimeSpan]::FromMilliseconds(260))
    $anim.Add_Completed({
        $media.Stop()
        $media.Close()
        $win.Close()
    })
    $media.BeginAnimation([System.Windows.UIElement]::OpacityProperty, $anim)
}

$media.Add_MediaEnded({ & $fadeAndClose })
$media.Add_MediaFailed({ & $fadeAndClose })
$win.Add_MouseLeftButtonDown({ & $fadeAndClose })
$win.Add_KeyDown({
    if ($_.Key -eq 'Escape' -or $_.Key -eq 'Space' -or $_.Key -eq 'Return') {
        & $fadeAndClose
    }
})

$timer = New-Object System.Windows.Threading.DispatcherTimer
$timer.Interval = [TimeSpan]::FromSeconds(7.0)
$timer.Add_Tick({
    $timer.Stop()
    & $fadeAndClose
})

$win.Add_Loaded({
    $media.Play()
    $timer.Start()
})

$win.ShowDialog() | Out-Null

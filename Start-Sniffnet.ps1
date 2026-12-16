Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$logDir = "C:\Program Files\Sniffnet\Sniffnet Logs"
$activeFile = Join-Path $logDir "sniffnet.pcap"
$activityLog = Join-Path $logDir "sniffnet_activity.log"
$lockFile = Join-Path $logDir "wrapper_session.lock"
$scriptPath = "C:\Program Files\Sniffnet\Start-Sniffnet.ps1"
$exePath = "C:\Program Files\Sniffnet\sniffnet.exe"
$adapterDesc = "YOUR_NETWORK_ADAPTER_DESCRIPTION"

$daysBeforeCompress = 3
$daysToKeep = 7
$maxFolderSizeGB = 15
$heartbeatIntervalMinutes = 30

function Write-ActivityLog {
    param([string]$Message)
    $ts = (Get-Date).ToString("dd-MM-yyyy HH:mm:ss")
    Add-Content -Path $activityLog -Value "[$ts] $Message" -ErrorAction SilentlyContinue
}

if (Test-Path $activityLog) {
    $lines = Get-Content $activityLog -ErrorAction SilentlyContinue
    if ($lines.Count -gt 500) {
        $lines | Select-Object -Last 500 | Set-Content $activityLog -ErrorAction SilentlyContinue
    }
}

Write-ActivityLog "=== Wrapper started (PID: $PID) ==="

if (Test-Path $lockFile) {
    $prevSession = Get-Content $lockFile -ErrorAction SilentlyContinue
    Write-ActivityLog "ALERT: Previous session ended abruptly without cleanup ($prevSession) - likely ended via Task Scheduler, Task Manager, or reboot."
}
Set-Content -Path $lockFile -Value "Wrapper PID: $PID, Started: $(Get-Date -Format 'dd-MM-yyyy HH:mm:ss')" -Force

# 0. Close overlapping wrapper instances
$oldWrappers = Get-CimInstance Win32_Process -Filter "Name = 'powershell.exe'" |
    Where-Object { $_.ProcessId -ne $PID -and $_.CommandLine -like "*Start-Sniffnet.ps1*" }

if ($oldWrappers) {
    foreach ($w in $oldWrappers) {
        Write-ActivityLog "WARNING: Overlapping wrapper detected (PID: $($w.ProcessId)). Terminating."
        Stop-Process -Id $w.ProcessId -Force -ErrorAction SilentlyContinue
    }
} else {
    Write-ActivityLog "Check OK: No overlapping wrapper scripts running."
}

# 1. Stop existing Sniffnet processes before archiving to release file locks
$oldSniffnet = Get-Process -Name "sniffnet" -ErrorAction SilentlyContinue
if ($oldSniffnet) {
    Write-ActivityLog "WARNING: Existing Sniffnet process(es) found (PID: $($oldSniffnet.Id -join ', ')). Stopping before archiving."
    $oldSniffnet | Stop-Process -Force -ErrorAction SilentlyContinue
    $oldSniffnet | Wait-Process -Timeout 5 -ErrorAction SilentlyContinue
}
# 2. Archive previous capture safely (with retry for kernel file-handle release)
if (Test-Path $activeFile) {
    $fileDate = (Get-Item $activeFile).LastWriteTime.ToString("dd-MM-yyyy_HH-mm-ss")
    $archiveName = "sniffnet_$fileDate.pcap"
    $archived = $false
    $lastErr = ""

    for ($attempt = 1; $attempt -le 10; $attempt++) {
        try {
            Rename-Item -Path $activeFile -NewName $archiveName -ErrorAction Stop
            Write-ActivityLog "Archived previous capture as $archiveName."
            $archived = $true
            break
        } catch {
            $lastErr = $_.Exception.Message
            Start-Sleep -Milliseconds 500
        }
    }

    if (-not $archived) {
        Write-ActivityLog "ERROR: Failed to archive previous capture after 10 attempts ($lastErr)."
    }
}
# 2. Archive previous capture safely (with retry for kernel file-handle release)
if (Test-Path $activeFile) {
    $fileDate = (Get-Item $activeFile).LastWriteTime.ToString("dd-MM-yyyy_HH-mm-ss")
    $archiveName = "sniffnet_$fileDate.pcap"
    $archived = $false
    $lastErr = ""

    for ($attempt = 1; $attempt -le 10; $attempt++) {
        try {
            Rename-Item -Path $activeFile -NewName $archiveName -ErrorAction Stop
            Write-ActivityLog "Archived previous capture as $archiveName."
            $archived = $true
            break
        } catch {
            $lastErr = $_.Exception.Message
            Start-Sleep -Milliseconds 500
        }
    }

    if (-not $archived) {
        Write-ActivityLog "ERROR: Failed to archive previous capture after 10 attempts ($lastErr)."
    }
}
# 2. Archive previous capture safely (with retry for kernel file-handle release)
if (Test-Path $activeFile) {
    $fileDate = (Get-Item $activeFile).LastWriteTime.ToString("dd-MM-yyyy_HH-mm-ss")
    $archiveName = "sniffnet_$fileDate.pcap"
    $archived = $false
    $lastErr = ""

    for ($attempt = 1; $attempt -le 10; $attempt++) {
        try {
            Rename-Item -Path $activeFile -NewName $archiveName -ErrorAction Stop
            Write-ActivityLog "Archived previous capture as $archiveName."
            $archived = $true
            break
        } catch {
            $lastErr = $_.Exception.Message
            Start-Sleep -Milliseconds 500
        }
    }

    if (-not $archived) {
        Write-ActivityLog "ERROR: Failed to archive previous capture after 10 attempts ($lastErr)."
    }
}
# 2. Archive previous capture safely (with retry for kernel file-handle release)
if (Test-Path $activeFile) {
    $fileDate = (Get-Item $activeFile).LastWriteTime.ToString("dd-MM-yyyy_HH-mm-ss")
    $archiveName = "sniffnet_$fileDate.pcap"
    $archived = $false
    $lastErr = ""

    for ($attempt = 1; $attempt -le 10; $attempt++) {
        try {
            Rename-Item -Path $activeFile -NewName $archiveName -ErrorAction Stop
            Write-ActivityLog "Archived previous capture as $archiveName."
            $archived = $true
            break
        } catch {
            $lastErr = $_.Exception.Message
            Start-Sleep -Milliseconds 500
        }
    }

    if (-not $archived) {
        Write-ActivityLog "ERROR: Failed to archive previous capture after 10 attempts ($lastErr)."
    }
}

# 2. Archive previous capture safely (with retry for kernel file-handle release)
if (Test-Path $activeFile) {
    $fileDate = (Get-Item $activeFile).LastWriteTime.ToString("dd-MM-yyyy_HH-mm-ss")
    $archiveName = "sniffnet_$fileDate.pcap"
    $archived = $false
    $lastErr = ""

    for ($attempt = 1; $attempt -le 10; $attempt++) {
        try {
            Rename-Item -Path $activeFile -NewName $archiveName -ErrorAction Stop
            Write-ActivityLog "Archived previous capture as $archiveName."
            $archived = $true
            break
        } catch {
            $lastErr = $_.Exception.Message
            Start-Sleep -Milliseconds 500
        }
    }

    if (-not $archived) {
        Write-ActivityLog "ERROR: Failed to archive previous capture after 10 attempts ($lastErr)."
    }
}

# 3. Launch Sniffnet first (Instant-Start)
$startTime = Get-Date
$proc = Start-Process $exePath -ArgumentList "-a `"$adapterDesc`"" -PassThru

if ($proc) {
    Write-ActivityLog "Started Sniffnet (PID: $($proc.Id))."
} else {
    Write-ActivityLog "ERROR: Failed to launch sniffnet.exe."
    Remove-Item -Path $lockFile -Force -ErrorAction SilentlyContinue
    exit 1
}

# 4. Hide main dashboard window via EnumWindows (matching "Sniffnet" window title)
Add-Type -TypeDefinition @"
using System;
using System.Text;
using System.Runtime.InteropServices;

public class WinHide {
    public delegate bool EnumWindowsProc(IntPtr hWnd, IntPtr lParam);
    [DllImport("user32.dll")] public static extern bool EnumWindows(EnumWindowsProc lpEnumFunc, IntPtr lParam);
    [DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr hWnd, out uint lpdwProcessId);
    [DllImport("user32.dll")] public static extern int GetWindowTextLength(IntPtr hWnd);
    [DllImport("user32.dll", CharSet = CharSet.Auto)] public static extern int GetWindowText(IntPtr hWnd, StringBuilder lpString, int nMaxCount);
    [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr hwnd, int nCmdShow);
    [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr hwnd);
    [DllImport("user32.dll")] public static extern bool IsWindowVisible(IntPtr hwnd);
    [DllImport("user32.dll")] public static extern bool IsIconic(IntPtr hwnd);

    public static IntPtr FindProcessWindow(int targetPid) {
        IntPtr found = IntPtr.Zero;
        EnumWindows((hWnd, lParam) => {
            uint pid;
            GetWindowThreadProcessId(hWnd, out pid);
            if (pid == (uint)targetPid) {
                int len = GetWindowTextLength(hWnd);
                if (len > 0) {
                    StringBuilder sb = new StringBuilder(len + 1);
                    GetWindowText(hWnd, sb, sb.Capacity);
                    if (sb.ToString().StartsWith("Sniffnet")) {
                        found = hWnd;
                        return false;
                    }
                }
            }
            return true;
        }, IntPtr.Zero);
        return found;
    }
}
"@

# Poll up to 10 seconds (40 x 250ms) so window hides immediately upon creation
$hwnd = [IntPtr]::Zero
for ($i = 0; $i -lt 40; $i++) {
    Start-Sleep -Milliseconds 250
    $hwnd = [WinHide]::FindProcessWindow($proc.Id)
    if ($hwnd -ne [IntPtr]::Zero) {
        break
    }
}

if ($hwnd -ne [IntPtr]::Zero) {
    [WinHide]::ShowWindow($hwnd, 0)
    Write-ActivityLog "Main dashboard window hidden successfully (HWND: $hwnd)."
} else {
    Write-ActivityLog "WARNING: Could not capture window handle within 10s; window may still be visible."
}

$script:manualAction = $false

$toggleWindow = {
    $liveHwnd = [WinHide]::FindProcessWindow($proc.Id)
    if ($liveHwnd -ne [IntPtr]::Zero) {
        if ([WinHide]::IsWindowVisible($liveHwnd) -and -not [WinHide]::IsIconic($liveHwnd)) {
            [WinHide]::ShowWindow($liveHwnd, 0)
        } else {
            [WinHide]::ShowWindow($liveHwnd, 9)
            [WinHide]::ShowWindow($liveHwnd, 5)
            [WinHide]::SetForegroundWindow($liveHwnd)
        }
    } else {
        Write-ActivityLog "WARNING: Unable to toggle window - no active window found for PID $($proc.Id)."
    }
}


# 5. Background Maintenance (5A: Delete >7d, 5B: Fast .NET Compress >3d, 5C: 15GB Cap)
$expiredFiles = Get-ChildItem -Path $logDir -Filter "sniffnet_*" |
    Where-Object { ($_.Extension -in ".pcap", ".zip") -and ($_.LastWriteTime -lt (Get-Date).AddDays(-$daysToKeep)) }

if ($expiredFiles) {
    $expiredFiles | Remove-Item -Force -ErrorAction SilentlyContinue
    Write-ActivityLog "Cleanup: Deleted $($expiredFiles.Count) expired archive(s) older than $daysToKeep days."
}

$filesToCompress = Get-ChildItem -Path $logDir -Filter "sniffnet_*.pcap" |
    Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-$daysBeforeCompress) }

foreach ($file in $filesToCompress) {
    $zipPath = [System.IO.Path]::ChangeExtension($file.FullName, ".zip")
    try {
        $origMB = [math]::Round(($file.Length / 1MB), 1)
        if (Test-Path $zipPath) {
            Remove-Item $zipPath -Force
        }
        $zipArchive = [System.IO.Compression.ZipFile]::Open($zipPath, [System.IO.Compression.ZipArchiveMode]::Create)
        [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zipArchive, $file.FullName, $file.Name, [System.IO.Compression.CompressionLevel]::Fastest) | Out-Null
        $zipArchive.Dispose()
        if (Test-Path $zipPath) {
            (Get-Item $zipPath).LastWriteTime = $file.LastWriteTime
            $zipMB = [math]::Round(((Get-Item $zipPath).Length / 1MB), 1)
            Remove-Item -Path $file.FullName -Force
            Write-ActivityLog "Compressed: $($file.Name) ($origMB MB -> $zipMB MB)."
        }
    } catch {
        if ($zipArchive) {
            $zipArchive.Dispose()
        }
        Write-ActivityLog "WARNING: Failed to compress $($file.Name): $($_.Exception.Message)"
    }
}

$maxBytes = $maxFolderSizeGB * 1GB
$folderFiles = Get-ChildItem -Path $logDir -Filter "sniffnet_*" |
    Where-Object { $_.Extension -in ".pcap", ".zip" } |
    Sort-Object LastWriteTime

$totalSize = ($folderFiles | Measure-Object -Property Length -Sum).Sum
if ($totalSize -gt $maxBytes) {
    foreach ($oldFile in $folderFiles) {
        if ($totalSize -le $maxBytes) {
            break
        }
        $freedBytes = $oldFile.Length
        $freedMB = [math]::Round(($freedBytes / 1MB), 1)
        Remove-Item -Path $oldFile.FullName -Force -ErrorAction SilentlyContinue
        $totalSize -= $freedBytes
        Write-ActivityLog "Size Guard: Removed oldest archive $($oldFile.Name) ($freedMB MB) to stay under $maxFolderSizeGB GB."
    }
}

# 6. ContextMenuStrip & Tray Icon (paired with Application::Run message loop)
$appContext = New-Object System.Windows.Forms.ApplicationContext
$trayIcon = New-Object System.Windows.Forms.NotifyIcon
$trayIcon.Icon = [System.Drawing.Icon]::ExtractAssociatedIcon($exePath)
$trayIcon.Text = "Sniffnet: Capturing | 0 MB | Up 0h 0m"

# Double-click tray icon to quickly toggle Sniffnet window
$trayIcon.Add_DoubleClick({ & $toggleWindow })

$contextMenu = New-Object System.Windows.Forms.ContextMenuStrip

$itemToggle = $contextMenu.Items.Add("Show / Hide Sniffnet")
$itemToggle.Add_Click({ & $toggleWindow })

$contextMenu.Items.Add("-") | Out-Null

$itemOpenLog = $contextMenu.Items.Add("Open Activity Log")
$itemOpenLog.Add_Click({
    if (-not (Test-Path $activityLog)) {
        New-Item $activityLog -ItemType File -Force | Out-Null
    }
    Start-Process "notepad.exe" "`"$activityLog`""
})

$itemOpenFolder = $contextMenu.Items.Add("Open Logs Folder")
$itemOpenFolder.Add_Click({
    Start-Process "explorer.exe" "`"$logDir`""
})

$contextMenu.Items.Add("-") | Out-Null

$itemRestart = $contextMenu.Items.Add("Restart Capture")
$itemRestart.Add_Click({
    Write-ActivityLog "RESTART: User triggered manual capture restart from tray menu."
    $script:manualAction = $true
    Remove-Item -Path $lockFile -Force -ErrorAction SilentlyContinue
    $appContext.ExitThread()
    Start-Process "powershell.exe" "-WindowStyle Hidden -ExecutionPolicy Bypass -File `"$scriptPath`""
})

$itemExit = $contextMenu.Items.Add("Exit Sniffnet")
$itemExit.Add_Click({
    Write-ActivityLog "EXIT: User stopped Sniffnet from tray menu."
    $script:manualAction = $true
    Stop-Process -Id $proc.Id -Force -ErrorAction SilentlyContinue
    $appContext.ExitThread()
})

$trayIcon.ContextMenuStrip = $contextMenu
$trayIcon.Visible = $true

# 7. Background Timer: 1-min live tooltip, 30-min heartbeat & crash monitor
$lastHeartbeat = Get-Date
$lastTooltipUpdate = Get-Date
$lastPcapSizeMB = 0

$timer = New-Object System.Windows.Forms.Timer
$timer.Interval = 1000
$timer.Add_Tick({
    if ($proc.HasExited) {
        $timer.Stop()
        $appContext.ExitThread()
        return
    }

    $now = Get-Date

    if (($now - $lastTooltipUpdate).TotalMinutes -ge 1) {
        $lastTooltipUpdate = $now
        $liveSizeMB = 0
        if (Test-Path $activeFile) {
            $liveSizeMB = [math]::Round(((Get-Item $activeFile).Length / 1MB), 2)
        }
        $uptime = $now - $startTime
        $tipText = "Sniffnet: $liveSizeMB MB | Up $([int]$uptime.TotalHours)h $($uptime.Minutes)m"
        if ($tipText.Length -gt 63) {
            $tipText = $tipText.Substring(0, 63)
        }
        $trayIcon.Text = $tipText
    }

    if (($now - $lastHeartbeat).TotalMinutes -ge $heartbeatIntervalMinutes) {
        $lastHeartbeat = $now
        $proc.Refresh()
        $currentSizeMB = 0
        if (Test-Path $activeFile) {
            $currentSizeMB = [math]::Round(((Get-Item $activeFile).Length / 1MB), 2)
        }
        $growthMB = [math]::Round(($currentSizeMB - $lastPcapSizeMB), 2)
        $lastPcapSizeMB = $currentSizeMB
        $runningCount = @(Get-Process -Name "sniffnet" -ErrorAction SilentlyContinue).Count
        $dupNote = ""
        if ($runningCount -gt 1) {
            $dupNote = " | WARNING: $runningCount instances detected!"
        }

        if ($growthMB -gt 0) {
            $captureStatus = "Capturing (+$growthMB MB)"
        } else {
            $adapter = Get-NetAdapter | Where-Object { $_.InterfaceDescription -eq $adapterDesc } | Select-Object -First 1
            if ($adapter -and $adapter.Status -ne "Up") {
                $captureStatus = "NO NETWORK (Adapter $($adapter.Status))"
            } else {
                $captureStatus = "IDLE/STALLED (0 MB growth)"
            }
        }
        Write-ActivityLog "HEARTBEAT: Running (PID: $($proc.Id), Responding: $($proc.Responding)) | Capture: $captureStatus, Total: $currentSizeMB MB$dupNote"
    }
})
$timer.Start()

[System.Windows.Forms.Application]::Run($appContext)

# 8. Cleanup lock, dispose tray icon & handle Crash Auto-Restart
$timer.Dispose()
Remove-Item -Path $lockFile -Force -ErrorAction SilentlyContinue
$trayIcon.Visible = $false
$trayIcon.Dispose()
$contextMenu.Dispose()

if (-not $script:manualAction) {
    $duration = [math]::Round(((Get-Date) - $startTime).TotalMinutes, 1)
    $exitCode = $proc.ExitCode
    if ($exitCode -eq 0) {
        Write-ActivityLog "STOPPED: Sniffnet closed normally/manually after $duration mins (ExitCode: $exitCode)."
    } else {
        Write-ActivityLog "ALERT: Sniffnet crashed or stopped unexpectedly after $duration mins (ExitCode: $exitCode). Auto-restarting in 10s..."
        Start-Sleep -Seconds 10
        Start-Process "powershell.exe" "-WindowStyle Hidden -ExecutionPolicy Bypass -File `"$scriptPath`""
    }
}

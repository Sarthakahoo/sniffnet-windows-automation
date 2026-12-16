# Sniffnet Windows Automation & Headless Tray Wrapper

Keep Sniffnet out of your taskbar and tucked cleanly into the Windows system tray—complete with automated PCAP archiving, Zip rotation, crash recovery, and Task Scheduler auto-start.

A lightweight PowerShell wrapper and Windows Task Scheduler configuration to run [Sniffnet](https://github.com/GyulyVGC/sniffnet) silently in the background with automated PCAP rotation, `.NET` Zip compression, a 15 GB storage cap, and a custom system tray controller.

## Features

- **Headless Background Capture:** Launches `sniffnet.exe` bound directly to your chosen network adapter and hides the main GUI window via Win32 `EnumWindows` polling without blocking packet capture.
- **Custom System Tray Controller:**
  - **Double-Click / Show / Hide Sniffnet:** Toggle the live Sniffnet dashboard anytime.
  - **Open Activity Log:** Quickly inspect `sniffnet_activity.log` in Notepad.
  - **Open Logs Folder:** Jump straight to your `.pcap` and `.zip` captures.
  - **Restart Capture:** Safely stop capture, archive the active `.pcap` with file-lock retry protection, and start a fresh session.
  - **Exit Sniffnet:** Cleanly stop capture, remove the session lock, and dispose of the tray icon.
- **Tiered Storage & Retention Lifecycle:**
  - **Days 0–3:** Kept as uncompressed `.pcap` files for instant opening in Sniffnet or Wireshark.
  - **Days 4–7:** Automatically compressed into `.zip` archives using low-RAM `.NET` `ZipFile` streaming (`CompressionLevel.Fastest`) while preserving original timestamps.
  - **7+ Days & 15 GB Cap:** Automatically deletes archives older than 7 days and enforces a hard 15 GB folder size limit (oldest files removed first).
- **Health Monitoring & Auto-Recovery:**
  - Live tray hover tooltip showing active `.pcap` size and session uptime.
  - 30-minute network-aware heartbeat logging process responsiveness, capture growth (`Capturing`, `NO NETWORK`, or `IDLE/STALLED`), and duplicate instance checks.
  - Automatic 10-second crash recovery and forensic lock-file detection if a previous session was force-killed.

## Prerequisites

1. **Windows 10 / 11** with **PowerShell 5.1+**.
2. **[Sniffnet](https://github.com/GyulyVGC/sniffnet)** installed at `C:\Program Files\Sniffnet\sniffnet.exe` (along with **Npcap**).

## Setup Instructions

### 1. Find Your Network Adapter Description
Open PowerShell and run:

```powershell
Get-NetAdapter | Select-Object Name, InterfaceDescription, Status
```

Copy the exact `InterfaceDescription` of your active Wi-Fi or Ethernet adapter.

### 2. Configure `Start-Sniffnet.ps1`
1. Create the logs folder: `C:\Program Files\Sniffnet\Sniffnet Logs\`
2. Place `Start-Sniffnet.ps1` inside `C:\Program Files\Sniffnet\`.
3. Open `Start-Sniffnet.ps1` and replace `YOUR_NETWORK_ADAPTER_DESCRIPTION` at the top of the script with the adapter description you copied in Step 1:

```powershell
$adapterDesc = "Your Adapter Description Here"
```

### 3. Configure Windows Task Scheduler
1. Open **Task Scheduler** and click **Create Task...**
2. **General Tab:**
   - **Name:** `Sniffnet Auto-Start`
   - Check **Run with highest privileges** (required for Npcap packet capture and `Program Files` access).
3. **Triggers Tab:**
   - **Trigger 1:** Begin the task **At log on**.
   - **Trigger 2:** Begin the task **On an event** -> Log: `System` | Source: `Microsoft-Windows-Power-Troubleshooter` | Event ID: `1` *(automatically archives and restarts capture on sleep/wake)*.
4. **Actions Tab:**
   - **Action:** Start a program
   - **Program/script:** `powershell.exe`
   - **Add arguments:**

```text
-WindowStyle Hidden -ExecutionPolicy Bypass -File "C:\Program Files\Sniffnet\Start-Sniffnet.ps1"
```

5. **Conditions Tab:**
   - Under **Power**, uncheck **Start the task only if the computer is on AC power**.
   - Uncheck **Stop if the computer switches to battery power** *(prevents Task Scheduler Event 327 from terminating the wrapper when unplugging a laptop)*.
6. **Settings Tab:**
   - Check **Allow task to be run on demand**.
   - Uncheck **Stop the task if it runs longer than**.
   - Under *If the task is already running, the following rule applies*, select **Stop the existing instance**.

## Files Included

- `Start-Sniffnet.ps1` — PowerShell wrapper handling process lifecycle, window hiding, tiered storage cleanup, system tray UI, and health monitoring.
- `Sniffnet_Automation_Reference.txt` — Complete technical reference covering paths, Task Scheduler settings, and troubleshooting notes.

# 🔄 Windows GPU Driver Reset Tool

A robust PowerShell utility to quickly restart your Windows display adapters (GPUs). This is highly useful for resolving graphical glitches, clearing VRAM, or recovering from display driver crashes without needing to reboot your entire system.

## ✨ Features
* **Automatic Privilege Escalation:** The script detects if it has Administrator rights and automatically requests them if missing.
* **Multi-GPU Support:** Iterates through and resets all active display adapters on the system.
* **Safe Restart Logic:** Pauses appropriately between disabling and enabling the device to ensure the OS registers the state change.
* **Visual Feedback:** Provides color-coded console output so you know exactly what is happening.

## 🚀 Installation & Setup

### 1. Save the Script
1. Create a dedicated folder for your scripts (for example, `C:\Scripts\`).
2. Create a new text file and paste the PowerShell script (found in the **The PowerShell Script** section below).
3. Save the file as `Reset-GPU.ps1`. Ensure your text editor doesn't accidentally append `.txt` to the end.

### 2. Create the Shortcut
To make the script easily accessible from your Desktop or Taskbar, you should create a Windows Shortcut:
1. Right-click on your Desktop (or desired folder), select **New**, and then click **Shortcut**.
2. In the "Type the location of the item" box, paste the following command, modifying the path to match exactly where you saved your script:
```cmd
   powershell.exe -ExecutionPolicy Bypass -WindowStyle Normal -File "C:\Scripts\Reset-GPU.ps1"
```


### 3. Force Administrator Elevation on the Shortcut
Bypassing manual right-clicks directly triggers the User Account Control (UAC) secure desktop prompt as soon as the shortcut is initiated:
1. Right-click the newly provisioned desktop shortcut and choose Properties.
2. Under the default Shortcut tab context, click the Advanced... button in the lower quadrant.
3. Check Run as administrator within the sub-panel overlay.
4. Click OK, then apply modifications by selecting Apply and OK inside the main frame.

(Optional Cosmetics) Click Change Icon... from the properties box and parse system resources like %SystemRoot%\System32\shell32.dll or imageres.dll to find an intuitive display or system sync glyph.

## 🛠️ Requirements & Compatibility
* **Operating System:** Windows 10, Windows 11, or Windows Server (2016/2019/2022) Architecture architectures.
* **Host Environment:** PowerShell Engine 5.1 or PowerShell Core 7.x+.
* **Permissions:** Local Administrator privilege authorization required (or UAC elevation challenge confirmation).

## 📄 License
This utility is structured under the terms of the MIT License. Feel free to modify, distribute, and integrate it into your automated workstation configurations.

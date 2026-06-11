<#
.SYNOPSIS
Resets the display adapter(s) on a Windows machine.
#>

# Ensure the script is running with Administrator privileges
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Warning "This script must be run as an Administrator. Please elevate your PowerShell session and try again."
    exit
}

Write-Host "Locating Display Adapters..." -ForegroundColor Cyan

# Fetch all devices classified as Display adapters (GPUs)
$DisplayAdapters = Get-PnpDevice -Class Display -ErrorAction Stop

if ($DisplayAdapters.Count -eq 0) {
    Write-Warning "No display adapters found."
    exit
}

foreach ($Adapter in $DisplayAdapters) {
    Write-Host "Resetting $($Adapter.FriendlyName)..." -ForegroundColor Yellow
    
    # Disable the adapter
    $Adapter | Disable-PnpDevice -Confirm:$false
    
    # Short pause to allow the system to register the disabled state
    Start-Sleep -Seconds 3
    
    # Re-enable the adapter
    $Adapter | Enable-PnpDevice -Confirm:$false
    
    Write-Host "$($Adapter.FriendlyName) has been successfully reset." -ForegroundColor Green
}

Write-Host "Graphics driver reset complete!" -ForegroundColor Cyan
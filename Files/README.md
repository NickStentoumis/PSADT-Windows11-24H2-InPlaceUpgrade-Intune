# Windows11ToUnsuported - Script Documentation

## Overview
This directory contains the core scripts and executables required for the Windows 11 24H2 upgrade process on unsupported hardware. These components work together to bypass hardware checks and execute the upgrade.

## Script Components

### 1. Windows11ToUnsuported.ps1
**Purpose**: Main registry modification script that bypasses Windows 11 hardware requirements

**Execution Context**: SYSTEM (via ServiceUI)

**Parameters**:
- `$currentPath` (Mandatory): The working directory path passed from the parent PSADT script

**Key Functions**:
1. **Logging Setup**
   - Creates log at `C:\ProgramData\Microsoft\IntuneManagementExtension\Logs\_Windows11Upgrade.log`
   - Falls back to `C:\Users\Public\_Windows11Upgrade.log` if primary location fails
   - Includes timestamp tracking for performance monitoring

2. **Registry Cleanup**
   - Removes existing compatibility markers that might block the upgrade:
     - `HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\CompatMarkers`
     - `HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Shared`
     - `HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\TargetVersionUpgradeExperienceIndicators`

3. **Registry Modifications for Bypass**
   
   **User-level modification:**
   - `HKCU:\SOFTWARE\Microsoft\PCHC`
     - Value: `UpgradeEligibility = 1`
     - Purpose: Marks the device as eligible for upgrade at user level

   **System-level modifications:**
   - `HKLM:\SYSTEM\Setup\MoSetup`
     - Value: `AllowUpgradesWithUnsupportedTPMOrCPU = 1`
     - Purpose: Core bypass for TPM and CPU requirements
   
   - `HKLM:\SYSTEM\Setup\LabConfig`
     - `BypassRAMCheck = 1` - Bypasses RAM requirement check
     - `BypassSecureBootCheck = 1` - Bypasses Secure Boot requirement
     - `BypassTPMCheck = 1` - Bypasses TPM 2.0 requirement

4. **Script Execution Chain**
   - Calls `Skip_TPM_Check_on_Dynamic_Update.cmd`
   - Launches `Windows11InstallationAssistant.exe` with parameters

**Error Handling**: 
- Each registry operation has specific error handling
- Distinguishes between missing keys vs missing values
- Exits gracefully with detailed error logging

### 2. Windows11InstallationAssistant.exe
**Purpose**: Official Microsoft Windows 11 Installation Assistant

**Source**: Downloaded from Microsoft

**Launch Parameters**:
```
/skipeula /auto upgrade /NoRestartUI /copylogs c:\
```

**Parameter Breakdown**:
- `/skipeula` - Skips End User License Agreement prompt
- `/auto upgrade` - Performs automatic in-place upgrade
- `/NoRestartUI` - Suppresses restart user interface
- `/copylogs c:\` - Copies upgrade logs to C:\ drive root

### 3. Skip_TPM_Check_on_Dynamic_Update.cmd
**Purpose**: Additional TPM bypass script for dynamic update phase

**Function**: Ensures TPM checks are bypassed during the Windows Update dynamic update process

**Timing**: Executed immediately before Windows11InstallationAssistant.exe

## Script Workflow

```mermaid
graph TD
    A[PSADT Invoke-AppDeployToolkit.ps1] -->|Calls with $currentPath| B[Windows11ToUnsuported.ps1]
    B --> C[Start Logging]
    C --> D[Delete Compatibility Markers]
    D --> E[Set UpgradeEligibility]
    E --> F[Set AllowUpgradesWithUnsupportedTPMOrCPU]
    F --> G[Set BypassRAMCheck]
    G --> H[Set BypassSecureBootCheck]
    H --> I[Set BypassTPMCheck]
    I --> J[Execute Skip_TPM_Check_on_Dynamic_Update.cmd]
    J --> K[Launch Windows11InstallationAssistant.exe]
    K --> L[Upgrade Process Begins]
```

## Registry Keys Summary

| Registry Path | Value Name | Type | Data | Purpose |
|--------------|------------|------|------|---------|
| HKCU:\SOFTWARE\Microsoft\PCHC | UpgradeEligibility | DWORD | 1 | User-level upgrade eligibility |
| HKLM:\SYSTEM\Setup\MoSetup | AllowUpgradesWithUnsupportedTPMOrCPU | DWORD | 1 | Main TPM/CPU bypass |
| HKLM:\SYSTEM\Setup\LabConfig | BypassRAMCheck | DWORD | 1 | Bypass 4GB RAM requirement |
| HKLM:\SYSTEM\Setup\LabConfig | BypassSecureBootCheck | DWORD | 1 | Bypass Secure Boot requirement |
| HKLM:\SYSTEM\Setup\LabConfig | BypassTPMCheck | DWORD | 1 | Bypass TPM 2.0 requirement |

## Log Analysis

### Log Location
Primary: `C:\ProgramData\Microsoft\IntuneManagementExtension\Logs\_Windows11Upgrade.log`

### Key Log Entries to Monitor
- `"UpgradeEligibility Changed"` - Confirms user eligibility set
- `"AllowUpgradesWithUnssuportedTMOOrCPU Changed"` - Main bypass active
- `"Windows Upgrade Procedure, completed successfully"` - Script completion
- `"Elapsed Time:"` - Total execution time


## Required Files Checklist
- [ ] Windows11ToUnsuported.ps1
- [ ] Windows11InstallationAssistant.exe (latest version from Microsoft)
- [ ] Skip_TPM_Check_on_Dynamic_Update.cmd

## Security Notes
⚠️ **Important Considerations**:
1. These scripts modify system registry keys that bypass Microsoft's security requirements
2. Running as SYSTEM context requires proper Intune configuration
3. Registry modifications persist after upgrade - consider cleanup in production
4. Logs may contain sensitive system information

## Troubleshooting Guide

### Issue: Registry modifications fail
**Solution**: Verify SYSTEM context execution and admin rights

### Issue: Installation Assistant doesn't start
**Solution**: Check file presence and PowerShell execution policy

### Issue: Upgrade fails despite registry changes
**Solution**: Review Windows Setup logs at `C:\$WINDOWS.~BT\Sources\Panther\setupact.log`


## Version Compatibility
- Tested with Windows 11 24H2 (Build 26100)
- Windows 10 source versions: 1607 and later
- PowerShell 5.1 or higher required

## Additional Notes
- Script includes Greek language logging markers
- Execution time tracking helps identify performance bottlenecks
- Fallback log location ensures logging even with restricted permissions
- All registry modifications are permanent unless manually reverted
# Windows 11 24H2 In-Place Upgrade for Unsupported Devices - PSADT Interactive Deployment

## Overview
This solution provides an automated, interactive Windows 11 24H2 upgrade path for devices that don't meet Microsoft's official hardware requirements. Built using PowerShell App Deploy Toolkit (PSADT), it delivers a user-friendly upgrade experience through Microsoft Intune while bypassing TPM, Secure Boot, and RAM checks.

## Key Features
- **Interactive User Experience**: Provides clear progress indicators and user notifications in Greek
- **Hardware Bypass**: Automatically configures registry keys to bypass TPM 2.0, Secure Boot, and RAM requirements
- **Intune Integration**: Deployed as Win32 app with ServiceUI for user interaction
- **Deferral Support**: Allows users to defer the upgrade up to 3 times
- **Automated Logging**: Comprehensive logging to track deployment progress

## Requirements
- Windows 10 devices (not meeting Windows 11 hardware requirements)
- Microsoft Intune for deployment
- Administrative privileges for installation
- Minimum 65GB free disk space

## Project Structure
```
Windows 11 Upgrade Package/
│
├── Files/
│   ├── Windows11ToUnsuported.ps1        # Registry modification script
│   ├── Windows11InstallationAssistant.exe # Microsoft's upgrade assistant
│   └── Skip_TPM_Check_on_Dynamic_Update.cmd # Additional TPM bypass script
│
├── Strings/
│   ├── ar/                              # Arabic localization
│   ├── cs/                              # Czech localization
│   ├── el/                              # Greek localization (primary)
│   └── [other languages]/               # Additional localizations
│
├── SupportFiles/
│   └── Add Supporting Files Here.txt    # Placeholder for additional files
│
├── Package/
│   └── [Package contents]               # Intune package output
│
├── PSAppDeployToolkit/
│   ├── Assets/
│   │   ├── AppIcon.png                  # Application icon
│   │   └── Banner.Classic.png           # Classic banner image
│   ├── Config/
│   │   └── config.psd1                  # PSADT configuration
│   ├── Frontend/                        # UI components
│   ├── lib/                             # PSADT libraries
│   ├── Strings/                         # PSADT localizations
│   ├── Templates/                       # PSADT templates
│   ├── PSAppDeployToolkit.cer           # Certificate
│   ├── PSAppDeployToolkit.psd1          # Module manifest
│   └── PSAppDeployToolkit.psm1          # Module file
│
├── Assets/                              # Additional assets
├── Config/                              # Additional configuration
├── Invoke-AppDeployToolkit.ps1          # Main deployment script
├── PSAppDeployToolkit.Extensions/       # PSADT extensions
├── ServiceUI.exe                        # ServiceUI for user interaction
└── COPYING.Lesser                       # License file
```

## Intune Deployment Configuration

### Install Command
```powershell
.\ServiceUI.exe -Process:explorer.exe Invoke-AppDeployToolkit.exe
```

### Uninstall Command
```powershell
.\ServiceUI.exe -Process:explorer.exe Invoke-AppDeployToolkit.exe -DeploymentType Uninstall
```

### Detection Method
- **Type**: Registry
- **Key Path**: `HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion`
- **Value Name**: `CurrentBuild`
- **Detection Rule**: String comparison
- **Operator**: Equals
- **Value**: `26100`

### Requirements
- **Operating System**: Windows 10 1607 and later
- **Architecture**: 64-bit

### User Experience Settings
- **Install behavior**: System
- **Device restart behavior**: App install may force a device restart
- **Return codes**: 
  - 0 = Success
  - 1641 = Success with restart
  - 3010 = Soft reboot required

## How It Works

### 1. Pre-Installation Phase
- Displays welcome message with deferral options (up to 3 times)
- Verifies 65GB free disk space
- Shows installation progress window

### 2. Registry Modifications
The solution modifies several registry keys to bypass hardware requirements:
- `HKCU:\SOFTWARE\Microsoft\PCHC\UpgradeEligibility`
- `HKLM:\SYSTEM\Setup\MoSetup\AllowUpgradesWithUnsupportedTPMOrCPU`
- `HKLM:\SYSTEM\Setup\LabConfig\BypassRAMCheck`
- `HKLM:\SYSTEM\Setup\LabConfig\BypassSecureBootCheck`
- `HKLM:\SYSTEM\Setup\LabConfig\BypassTPMCheck`

### 3. Installation Phase
- Executes TPM bypass script
- Launches Windows 11 Installation Assistant with silent parameters
- Monitors upgrade progress

### 4. Post-Installation
- Displays completion message
- Initiates device restart

## Logging
Logs are created at:
- Primary: `C:\ProgramData\Microsoft\IntuneManagementExtension\Logs\_Windows11Upgrade.log`
- Backup: `C:\Users\Public\_Windows11Upgrade.log`

## Localization
The solution includes Greek language support with custom messages:
- Installation Title: "Ενημέρωση Windows 11"
- Progress Message: "Πραγματοποιείται λήψη και εγκατάσταση των Windows 11"
- Completion Message: "Η διαδικασία ολοκληρώθηκε. Θα πραγματοποιηθεί επανεκκίνηση της συσκευής"

## Security Considerations
⚠️ **Important**: This solution bypasses Microsoft's hardware requirements for Windows 11. Consider the following:
- Devices may not receive all security updates
- Some features may not function correctly
- Microsoft does not officially support this configuration
- Use only in controlled environments where hardware upgrade is not feasible

## Troubleshooting
1. **Upgrade fails to start**: Check log files for registry modification errors
2. **User cannot see interface**: Verify ServiceUI is running in user context
3. **Detection fails**: Ensure CurrentBuild value updates to 26100 after upgrade
4. **Disk space errors**: Verify at least 65GB free space before deployment

## License
This project uses PSAppDeployToolkit which is licensed under GNU LGPLv3. See COPYING.Lesser for details.

## Support
For issues or questions, please create an issue in this repository.

## Disclaimer
This tool is provided as-is for organizations needing to upgrade legacy hardware. Use at your own risk and ensure compliance with your organization's policies and Microsoft licensing terms.
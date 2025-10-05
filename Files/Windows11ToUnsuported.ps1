param(
    [Parameter(Mandatory = $true)]
    [String]$currentPath
)


#Path Where The Log File Is Stored
$logpath = "C:\ProgramData\Microsoft\IntuneManagementExtension\Logs\_Windows11Upgrade.log"
$backupLogpath = "C:\Users\Public\_Windows11Upgrade.log"

if(Test-Path -Path $logpath){
    Remove-Item -Path $logpath
}

#Start Logging
try{
    Start-Transcript -Path $logpath -IncludeInvocationHeader -ErrorAction Stop
}
catch{
    if(Test-Path -Path $logpath){
        Remove-Item -Path $logpath
    }
    Start-Transcript -Path $backupLogpath -IncludeInvocationHeader
}

$TimeinSeconds = [System.Diagnostics.Stopwatch]::StartNew()
Write-Host "$(Get-Date): Current Path is: $currentPath"


$keys = @(
    "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\CompatMarkers",
    "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Shared",
    "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\TargetVersionUpgradeExperienceIndicators"
)

foreach ($key in $keys) {
    try {
        if (Test-Path $key) {
            Remove-Item -Path $key -Recurse -Force -ErrorAction Stop
            Write-Host "$(Get-Date): Deleted: $key"
        } else {
            Write-Host "$(Get-Date): Key not found: $key"
        }
    } catch {
        Write-Host "Failed to delete $key. Error: $_"
    }
}

#Key And Value To Create In Regisrty
$KeyPath = "HKCU:\SOFTWARE\Microsoft\PCHC"
$ValueName = "UpgradeEligibility" 

try{
    $ValueData = (Get-ItemProperty -Path $KeyPath -Name $valueName -ErrorAction Stop).$ValueName
    if($ValueData -ne 1){
        Write-Host "$(Get-Date) Enabling UpgradeEligibility"
        Set-ItemProperty -Path $KeyPath -Name $ValueName -Value 1 -Force -ErrorAction Stop
        $ValueData = (Get-ItemProperty -Path $KeyPath -Name $valueName -ErrorAction Stop).$ValueName
        Write-Host "$(Get-Date) UpgradeEligibility Changed. $ValueName is $ValueData"
    }

}
#If Value Does Not Exists Create It
catch [System.Management.Automation.PSArgumentException]{
    Write-Host "$(Get-Date) $Valuename Does Not Exist, Creating Value"
    New-ItemProperty -Path $KeyPath -Name $ValueName -PropertyType DWord -Value 1 -Force -ErrorAction Stop
}
#If Reg Key Does Not Exists Create It
catch [System.Management.Automation.ItemNotFoundException]{
    Write-Host "$(Get-Date) Regisrty Key Does Not Exist, Creating Key"
    New-Item -Path $KeyPath -Force -ErrorAction Stop
    New-ItemProperty -Path $KeyPath -Name $ValueName -PropertyType DWord -Value 1 -Force -ErrorAction Stop
    Write-Host "$(Get-Date) $Valuename Created"
}
catch{
    Write-Host "$(Get-Date) An Error Occured While Creating $ValueName"
    $ErrorMessage = $_.Exception.Message
    Write-Error $ErrorMessage
    Write-Host "Elapsed Time: $([math]::Round($TimeinSeconds.Elapsed.TotalSeconds, 3))"
    Stop-Transcript
    EXIT
}

#Key And Value To Create In Regisrty
$KeyPath = "HKLM:\SYSTEM\Setup\MoSetup"
$ValueName = "AllowUpgradesWithUnsupportedTPMOrCPU" 

try{
    $ValueData = (Get-ItemProperty -Path $KeyPath -Name $valueName -ErrorAction Stop).$ValueName
    if($ValueData -ne 1){
        Write-Host "$(Get-Date) Changing the AllowUpgradesWithUnssuportedTMOOrCPU"
        Set-ItemProperty -Path $KeyPath -Name $ValueName -Value 1 -Force -ErrorAction Stop
        $ValueData = (Get-ItemProperty -Path $KeyPath -Name $valueName -ErrorAction Stop).$ValueName
        Write-Host "$(Get-Date) AllowUpgradesWithUnssuportedTMOOrCPU Changed. $ValueName is $ValueData"
    }

}
#If Value Does Not Exists Create It
catch [System.Management.Automation.PSArgumentException]{
    Write-Host "$(Get-Date) $Valuename Does Not Exist, Creating Value"
    New-ItemProperty -Path $KeyPath -Name $ValueName -PropertyType DWord -Value 1 -Force -ErrorAction Stop
}
#If Reg Key Does Not Exists Create It
catch [System.Management.Automation.ItemNotFoundException]{
    Write-Host "$(Get-Date) Regisrty Key Does Not Exist, Creating Key"
    New-Item -Path $KeyPath -Force -ErrorAction Stop
    New-ItemProperty -Path $KeyPath -Name $ValueName -PropertyType DWord -Value 1 -Force -ErrorAction Stop
    Write-Host "$(Get-Date) $Valuename Created"
}
catch{
    Write-Host "$(Get-Date) An Error Occured While Creating $ValueName"
    $ErrorMessage = $_.Exception.Message
    Write-Error $ErrorMessage
    Write-Host "Elapsed Time: $([math]::Round($TimeinSeconds.Elapsed.TotalSeconds, 3))"
    Stop-Transcript
    EXIT

}

#Key And Value To Create In Regisrty
$KeyPath = "HKLM:\SYSTEM\Setup\LabConfig"
$ValueName = "BypassRAMCheck" 

try{
    $ValueData = (Get-ItemProperty -Path $KeyPath -Name $valueName -ErrorAction Stop).$ValueName
    if($ValueData -ne 1){
        Write-Host "$(Get-Date) Enabling BypassRAMCheck"
        Set-ItemProperty -Path $KeyPath -Name $ValueName -Value 1 -Force -ErrorAction Stop
        $ValueData = (Get-ItemProperty -Path $KeyPath -Name $valueName -ErrorAction Stop).$ValueName
        Write-Host "$(Get-Date) Enabled. $ValueName is $ValueData"
    }

}
#If Value Does Not Exists Create It
catch [System.Management.Automation.PSArgumentException]{
    Write-Host "$(Get-Date) $Valuename Does Not Exist, Creating Value"
    New-ItemProperty -Path $KeyPath -Name $ValueName -PropertyType DWord -Value 1 -Force -ErrorAction Stop
}
#If Reg Key Does Not Exists Create It
catch [System.Management.Automation.ItemNotFoundException]{
    Write-Host "$(Get-Date) Regisrty Key Does Not Exist, Creating Key"
    New-Item -Path $KeyPath -Force -ErrorAction Stop
    New-ItemProperty -Path $KeyPath -Name $ValueName -PropertyType DWord -Value 1 -Force -ErrorAction Stop
    Write-Host "$(Get-Date) $Valuename Created"
}
catch{
    Write-Host "$(Get-Date) An Error Occured While Creating $ValueName"
    $ErrorMessage = $_.Exception.Message
    Write-Error $ErrorMessage
    Write-Host "Elapsed Time: $([math]::Round($TimeinSeconds.Elapsed.TotalSeconds, 3))"
    Stop-Transcript
    EXIT
}

#Key And Value To Create In Regisrty
$KeyPath = "HKLM:\SYSTEM\Setup\LabConfig"
$ValueName = "BypassSecureBootCheck" 

try{
    $ValueData = (Get-ItemProperty -Path $KeyPath -Name $valueName -ErrorAction Stop).$ValueName
    if($ValueData -ne 1){
        Write-Host "$(Get-Date) Enabling BypassSecureBootCheck"
        Set-ItemProperty -Path $KeyPath -Name $ValueName -Value 1 -Force -ErrorAction Stop
        $ValueData = (Get-ItemProperty -Path $KeyPath -Name $valueName -ErrorAction Stop).$ValueName
        Write-Host "$(Get-Date) Enabled BypassSecureBootCheck. $ValueName is $ValueData"
    }

}
#If Value Does Not Exists Create It
catch [System.Management.Automation.PSArgumentException]{
    Write-Host "$(Get-Date) $Valuename Does Not Exist, Creating Value"
    New-ItemProperty -Path $KeyPath -Name $ValueName -PropertyType DWord -Value 1 -Force -ErrorAction Stop
}
#If Reg Key Does Not Exists Create It
catch [System.Management.Automation.ItemNotFoundException]{
    Write-Host "$(Get-Date) Regisrty Key Does Not Exist, Creating Key"
    New-Item -Path $KeyPath -Force -ErrorAction Stop
    New-ItemProperty -Path $KeyPath -Name $ValueName -PropertyType DWord -Value 1 -Force -ErrorAction Stop
    Write-Host "$(Get-Date) $Valuename Created"
}
catch{
    Write-Host "$(Get-Date) An Error Occured While Creating $ValueName"
    $ErrorMessage = $_.Exception.Message
    Write-Error $ErrorMessage
    Write-Host "Elapsed Time: $([math]::Round($TimeinSeconds.Elapsed.TotalSeconds, 3))"
    Stop-Transcript
    EXIT
}

#Key And Value To Create In Regisrty
$KeyPath = "HKLM:\SYSTEM\Setup\LabConfig"
$ValueName = "BypassTPMCheck" 

try{
    $ValueData = (Get-ItemProperty -Path $KeyPath -Name $valueName -ErrorAction Stop).$ValueName
    if($ValueData -ne 1){
        Write-Host "$(Get-Date) Enabling BypassTPMCheck"
        Set-ItemProperty -Path $KeyPath -Name $ValueName -Value 1 -Force -ErrorAction Stop
        $ValueData = (Get-ItemProperty -Path $KeyPath -Name $valueName -ErrorAction Stop).$ValueName
        Write-Host "$(Get-Date) Enabled BypassTPMCheck. $ValueName is $ValueData"
    }

}
#If Value Does Not Exists Create It
catch [System.Management.Automation.PSArgumentException]{
    Write-Host "$(Get-Date) $Valuename Does Not Exist, Creating Value"
    New-ItemProperty -Path $KeyPath -Name $ValueName -PropertyType DWord -Value 1 -Force -ErrorAction Stop
}
#If Reg Key Does Not Exists Create It
catch [System.Management.Automation.ItemNotFoundException]{
    Write-Host "$(Get-Date) Regisrty Key Does Not Exist, Creating Key"
    New-Item -Path $KeyPath -Force -ErrorAction Stop
    New-ItemProperty -Path $KeyPath -Name $ValueName -PropertyType DWord -Value 1 -Force -ErrorAction Stop
    Write-Host "$(Get-Date) $Valuename Created"
}
catch{
    Write-Host "$(Get-Date) An Error Occured While Creating $ValueName"
    $ErrorMessage = $_.Exception.Message
    Write-Error $ErrorMessage
    Write-Host "Elapsed Time: $([math]::Round($TimeinSeconds.Elapsed.TotalSeconds, 3))"
    Stop-Transcript
    EXIT
}

Write-Host "$(Get-Date): Changed all necessary regkeys, going to start the upgrade procedure"

try{
    Start-Process -FilePath "$currentPath\Files\Skip_TPM_Check_on_Dynamic_Update.cmd" -ErrorAction Stop
}
catch{
    Write-Host "$(Get-Date): Error Trying to initiate SkipTPM Script"
    $errorMsg = $_.Exception.Message
    Write-Host $errorMsg
    Write-Host "Elapsed Time: $([math]::Round($TimeinSeconds.Elapsed.TotalSeconds, 3))"
    Stop-Transcript
    EXIT
}

try{
    Start-Process -FilePath "$currentPath\Files\Windows11InstallationAssistant.exe" -ArgumentList "/skipeula /auto upgrade /NoRestartUI /copylogs c:\" -ErrorAction Stop
}
catch{
    Write-Host "$(Get-Date): Error Trying to initiate the Windows11InstallationAssistant"
    $errorMsg = $_.Exception.Message
    Write-Host $errorMsg
    Write-Host "Elapsed Time: $([math]::Round($TimeinSeconds.Elapsed.TotalSeconds, 3))"
    Stop-Transcript
    EXIT
}

Write-Host "$(Get-Date): Windows Upgrade Procedure, completed successfully"
Write-Host "Elapsed Time: $([math]::Round($TimeinSeconds.Elapsed.TotalSeconds, 3))"
Stop-Transcript

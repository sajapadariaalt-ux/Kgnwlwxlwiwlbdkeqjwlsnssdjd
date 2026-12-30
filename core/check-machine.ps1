# Report actual runner resources; do not assume the selected image has exact capacity.
$ErrorActionPreference = "Stop"

$computer = Get-CimInstance Win32_ComputerSystem
$cpu = Get-CimInstance Win32_Processor | Measure-Object -Property NumberOfLogicalProcessors -Sum
$os = Get-CimInstance Win32_OperatingSystem
$disk = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"

[pscustomobject]@{
    ComputerName = $env:COMPUTERNAME
    OS = $os.Caption
    CPU_LogicalProcessors = $cpu.Sum
    RAM_GB = [math]::Round($computer.TotalPhysicalMemory / 1GB, 2)
    C_Drive_Free_GB = [math]::Round($disk.FreeSpace / 1GB, 2)
} | Format-List

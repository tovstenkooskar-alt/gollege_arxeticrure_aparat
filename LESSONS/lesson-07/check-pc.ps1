Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
$ErrorActionPreference = 'Stop'
$cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
$gpu = nvidia-smi --query-gpu=name,memory.total,driver_version,power.limit --format=csv,noheader,nounits |
    Select-Object -First 1 | ConvertFrom-Csv -Header Model,Memory,Driver,Limit
$report = [Windows.Forms.Form]::new()
$report.Text = 'Параметры оборудования'
$report.ClientSize = [Drawing.Size]::new(920,440)
$report.BackColor = [Drawing.Color]::White
$report.FormBorderStyle = 'FixedDialog'
function Add-ReportRow($key, $value, $top) {
    $label = [Windows.Forms.Label]::new()
    $label.Location = [Drawing.Point]::new(26,$top)
    $label.Size = [Drawing.Size]::new(870,34)
    if ($value) {
        $label.Font = [Drawing.Font]::new('Consolas',13)
        $label.Text = '{0,-34} {1}' -f $key,$value
    } else {
        $label.Font = [Drawing.Font]::new('Segoe UI',14,[Drawing.FontStyle]::Bold)
        $label.ForeColor = [Drawing.Color]::FromArgb(19,77,108)
        $label.Text = $key
    }
    $report.Controls.Add($label)
}
Add-ReportRow 'Видеокарта  /  nvidia-smi' '' 14
Add-ReportRow 'Модель' $gpu.Model 59
Add-ReportRow 'Объём памяти' "$($gpu.Memory) MiB" 95
Add-ReportRow 'Версия драйвера' $gpu.Driver 131
Add-ReportRow 'Лимит мощности' "$($gpu.Limit) W" 167
Add-ReportRow 'Процессор  /  Win32_Processor' '' 216
Add-ReportRow 'Модель' $cpu.Name 262
Add-ReportRow 'VirtualizationFirmwareEnabled' ([string]$cpu.VirtualizationFirmwareEnabled) 298
Add-ReportRow 'VMMonitorModeExtensions' ([string]$cpu.VMMonitorModeExtensions) 334
Add-ReportRow 'SLAT' ([string]$cpu.SecondLevelAddressTranslationExtensions) 370
$report.StartPosition = 'Manual'
$report.Location = [Drawing.Point]::Empty
$report.Show()
[Windows.Forms.Application]::DoEvents()
$bitmap = [Drawing.Bitmap]::new($report.Width,$report.Height)
$report.DrawToBitmap($bitmap,[Drawing.Rectangle]::new(0,0,$report.Width,$report.Height))
$bitmap.Save((Join-Path $PSScriptRoot 'hardware.png'),[Drawing.Imaging.ImageFormat]::Png)
$bitmap.Dispose()
$report.Close()
$report.Dispose()

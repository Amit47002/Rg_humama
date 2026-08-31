$CsvPath = "C:\DevOps-Insider-batch-18\08-31-2026\Rg_humama\Enveroment\rg.csv"
$TfvarsPath = "C:\DevOps-Insider-batch-18\08-31-2026\Rg_humama\Enveroment\terraform.tfvars"

$rgs = Import-Csv $CsvPath

$output = "rgs = {`n"

$count = 1

foreach ($rg in $rgs) {

    $output += @"
    rg$count = {
        name     = "$($rg.name)"
        location = "$($rg.location)"
    }

"@

    $count++
}

$output += "}`n"

Set-Content -Path $TfvarsPath -Value $output

Write-Host "terraform.tfvars file generated successfully!"
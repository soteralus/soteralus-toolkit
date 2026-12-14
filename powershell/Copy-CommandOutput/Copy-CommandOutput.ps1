
function Copy-CommandOutput {
    param(
        [Parameter(Mandatory)]
        [scriptblock]$Command
    )

    $global:LASTEXITCODE = 0
    $captured = [System.Collections.Generic.List[object]]::new()
    $failureText = $null

    try {
        & $Command 2>&1 | ForEach-Object {
            [void]$captured.Add($_)
        }
    }
    catch {
        $failureText = ($_ | Out-String).TrimEnd()

        if ($global:LASTEXITCODE -eq 0) {
            $global:LASTEXITCODE = 1
        }
    }

    $exitCode = $global:LASTEXITCODE
    $output = ($captured | Out-String).TrimEnd()

    if ($failureText) {
        if ($output) {
            $output += "`r`n"
        }
        $output += "=== POWERSHELL ERROR ===`r`n$failureText"
    }

    if ([string]::IsNullOrWhiteSpace($output)) {
        $output = "(No output)"
    }

    $clipboardText = "$output`r`n`r`nExit code: $exitCode"

    try {
        Set-Clipboard -Value $clipboardText
        $clipboardStatus = "Output and exit code copied to clipboard."
    }
    catch {
        $clipboardStatus = "WARNING: Clipboard copy failed: $($_.Exception.Message)"
    }

    Write-Host $output
    Write-Host "`nExit code: $exitCode"
    Write-Host $clipboardStatus
}

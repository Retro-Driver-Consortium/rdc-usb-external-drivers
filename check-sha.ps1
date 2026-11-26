# Verifies SHA256.TXT against the files beside this script.
# Usage:  powershell -NoProfile -ExecutionPolicy Bypass -File check-sha.ps1
# Exit code 0 when every file matches; 1 otherwise.
$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$list = Join-Path $here 'SHA256.TXT'
$bad = 0
$n = 0
foreach ($line in [IO.File]::ReadAllLines($list)) {
    if ($line -notmatch '^\s*([0-9a-fA-F]{64})\s{2}(\S.*?)\s*$') { continue }
    $want = $Matches[1].ToLowerInvariant()
    $rel = $Matches[2]
    $path = Join-Path $here ($rel -replace '/', '\')
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        Write-Output ("MISSING  {0}" -f $rel)
        $bad++
        continue
    }
    $got = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash.ToLowerInvariant()
    $n++
    if ($got -ne $want) {
        Write-Output ("FAIL     {0}" -f $rel)
        $bad++
    }
}
Write-Output ("{0} files checked, {1} failed." -f $n, $bad)
if ($bad -gt 0) { exit 1 }
Write-Output 'All files match SHA256.TXT.'

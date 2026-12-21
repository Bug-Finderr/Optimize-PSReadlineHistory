<#
.SYNOPSIS
    Removes duplicate and short commands from the PSReadLine history file, keeping the latest copy of each.
    Based on https://gist.github.com/rkeithhill/4099bfd8420eed0e6dbc by @rkeithhill.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [string]$HistoryPath = (Get-PSReadLineOption).HistorySavePath,
    [int]$MinimumCommandLength = 5
)
$ErrorActionPreference = 'Stop'

$HistoryPath = Convert-Path -LiteralPath $HistoryPath
$origSize = (Get-Item -LiteralPath $HistoryPath).Length

# PSReadLine saves each line of a multiline command with a trailing backtick.
$commands = [System.Collections.Generic.List[string]]::new()
$pending = [System.Text.StringBuilder]::new()
foreach ($line in Get-Content -LiteralPath $HistoryPath -Encoding UTF8) {
    $line = $line.TrimEnd()
    if ($line.EndsWith('`', [System.StringComparison]::Ordinal)) { $null = $pending.AppendLine($line); continue }
    if ($pending.Length) { $line = $pending.Append($line).ToString(); $null = $pending.Clear() }
    $commands.Add($line.TrimStart())
}

$comparer = if ($IsLinux) { [System.StringComparer]::Ordinal } else { [System.StringComparer]::OrdinalIgnoreCase }
$seen = [System.Collections.Generic.HashSet[string]]::new($comparer)
$kept = [System.Collections.Generic.List[string]]::new()
$short = 0
for ($i = $commands.Count - 1; $i -ge 0; $i--) {
    if ($commands[$i].Length -lt $MinimumCommandLength) { $short++ }
    elseif ($seen.Add($commands[$i])) { $kept.Add($commands[$i]) }
}
$kept.Reverse()

if ($PSCmdlet.ShouldProcess($HistoryPath, 'Remove duplicate and short commands')) {
    Copy-Item -LiteralPath $HistoryPath "$HistoryPath.bak"
    [System.IO.File]::WriteAllLines($HistoryPath, $kept, [System.Text.UTF8Encoding]::new($false, $true))
    $newSize = (Get-Item -LiteralPath $HistoryPath).Length
}
else {
    $newSize = ($kept | ForEach-Object { [System.Text.Encoding]::UTF8.GetByteCount($_) + [Environment]::NewLine.Length } | Measure-Object -Sum).Sum
}

Write-Host "Removed $($commands.Count - $short - $kept.Count) duplicate and $short short commands, $($commands.Count) down to $($kept.Count)."
Write-Host ('History file {0:F1} KB down to {1:F1} KB.' -f ($origSize / 1KB), ($newSize / 1KB))

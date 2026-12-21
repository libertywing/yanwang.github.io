param([string]$Root = (Split-Path -Parent $PSScriptRoot))
$ErrorActionPreference = 'Stop'
$manifestPath = Join-Path $Root 'investigation_manifest_v1.json'
if (!(Test-Path -LiteralPath $manifestPath)) { throw "missing investigation_manifest_v1.json" }
$m = Get-Content -LiteralPath $manifestPath -Raw -Encoding UTF8 | ConvertFrom-Json
if ($m.chapters.Count -ne 5) { throw "expected 5 chapters" }
foreach ($ch in $m.chapters) {
  $ids = @($ch.evidence | ForEach-Object { $_.id })
  if ($ids.Count -eq 0) { throw "chapter $($ch.n) has no evidence" }
  foreach ($e in $ch.evidence) {
    foreach ($field in 'id','story_event','observation','source_asset','delivery','entry_condition') {
      if ($null -eq $e.$field) { throw "chapter $($ch.n) evidence missing $field" }
    }
    $asset = Join-Path $Root ($e.source_asset -replace '/', '\')
    if (!(Test-Path -LiteralPath $asset)) { throw "missing source asset $($e.source_asset)" }
    foreach ($pre in @($e.entry_condition)) {
      if ($ids -notcontains $pre) { throw "unknown entry condition $pre in $($e.id)" }
    }
  }
  foreach ($link in @($ch.chain)) {
    $parts = $link -split '\|'
    if ($parts.Count -ne 3 -or $ids -notcontains $parts[0] -or $ids -notcontains $parts[2]) { throw "invalid chain $link in chapter $($ch.n)" }
  }
  if (@($ch.evidence | Where-Object { $_.must_show }).Count -eq 0) { throw "chapter $($ch.n) has no must_show evidence" }
}
Write-Output "INVESTIGATION PASS: $($m.build), $($m.chapters.Count) chapters"

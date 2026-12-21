param(
  [string]$Root = (Split-Path -Parent $PSScriptRoot)
)
$ErrorActionPreference = 'Stop'
$fail = @()

function Require-File([string]$RelativePath) {
  $path = Join-Path $Root $RelativePath
  if (!(Test-Path -LiteralPath $path -PathType Leaf)) { $script:fail += "缺少文件 $RelativePath"; return $false }
  if ((Get-Item -LiteralPath $path).Length -lt 1000) { $script:fail += "文件过小 $RelativePath"; return $false }
  return $true
}

Require-File 'index.html' | Out-Null
Require-File 'action_coverage.json' | Out-Null
Require-File 'action_catalog.json' | Out-Null
Require-File 'BUILD_MANIFEST.json' | Out-Null
foreach($n in 1..5){ Require-File ("media/{0:00}.mp4" -f $n) | Out-Null }

$readUtf8 = {
  param([string]$Path)
  [System.Text.Encoding]::UTF8.GetString([System.IO.File]::ReadAllBytes($Path))
}
$coverage = (& $readUtf8 (Join-Path $Root 'action_coverage.json')) | ConvertFrom-Json
$catalogData = (& $readUtf8 (Join-Path $Root 'action_catalog.json')) | ConvertFrom-Json
$catalog = @($catalogData.PSObject.Properties['items'].Value)
$index = & $readUtf8 (Join-Path $Root 'index.html')
$manifest = (& $readUtf8 (Join-Path $Root 'BUILD_MANIFEST.json')) | ConvertFrom-Json

if($catalog.Count -lt 1) { $fail += '动作档案索引为空' }
if(@($catalog | Select-Object -ExpandProperty id -Unique).Count -ne $catalog.Count) { $fail += '动作档案索引存在重复 id' }
if(@($catalog | Select-Object -ExpandProperty asset -Unique).Count -ne $catalog.Count) { $fail += '动作档案索引存在重复 asset' }
foreach($item in $catalog){
  if(!$item.asset -or !$item.label -or @($item.chapters).Count -lt 1) { $fail += "动作档案条目字段不完整 $($item.id)"; continue }
  Require-File $item.asset | Out-Null
  foreach($ch in @($item.chapters)){ if($ch -notin (1..5)){ $fail += "动作档案条目章节非法 $($item.id): $ch" } }
}
foreach($e in @($coverage.events)){ Require-File $e.asset | Out-Null }

if($index -notmatch 'physical-v14') { $fail += 'index.html 没有 physical-v14 媒体版本' }
if($index -match 'PENDING_HASHES') { $fail += 'index.html 仍含 PENDING_HASHES' }
if($index -notmatch 'actionScenes') { $fail += 'index.html 没有动作切镜配置' }
if($index -notmatch 'actionCatalog') { $fail += 'index.html 没有动作档案索引脚本' }
if($index -notmatch 'veil\.upstairs\.five\.physical\.v14') { $fail += 'index.html 没有 v14 进度键' }
if($manifest.build -ne 'physical-recut-v14') { $fail += 'BUILD_MANIFEST.build 不是 physical-recut-v14' }
if($manifest.actionCatalog -ne 'action_catalog.json') { $fail += 'BUILD_MANIFEST 没有 action_catalog.json' }
if($coverage.build -ne 'physical-recut-v14') { $fail += 'action_coverage.build 不是 physical-recut-v14' }
if($coverage.actionCatalog -ne 'action_catalog.json') { $fail += 'action_coverage 没有 action_catalog.json' }

$chapterData = [regex]::Match($index,'<script type="application/json" id="index">(.*?)</script>','Singleline').Groups[1].Value | ConvertFrom-Json
$catalogScript = [regex]::Match($index,'<script type="application/json" id="actionCatalog">(.*?)</script>','Singleline').Groups[1].Value | ConvertFrom-Json
if($chapterData.Count -ne 5) { $fail += "章节数不是 5，而是 $($chapterData.Count)" }
if(@($catalogScript.PSObject.Properties['items'].Value).Count -ne $catalog.Count) { $fail += '页面内动作档案索引与 action_catalog.json 数量不一致' }
if(@($coverage.events).Count -lt 5) { $fail += '动作覆盖事件少于五条' }
foreach($n in 1..5){ if(@($coverage.events | Where-Object chapter -eq $n).Count -lt 1){ $fail += "第$n章没有动作证据" } }

$actionConfig = [regex]::Match($index, 'const actionScenes = \{(.*?)\n  \}', 'Singleline').Groups[1].Value
$pageRefs = @([regex]::Matches($actionConfig, "media/actions/[^']+\.mp4") | ForEach-Object Value) | Sort-Object -Unique
$catalogRefs = @($catalog | Where-Object { $_.asset -like 'media/actions/*' } | Select-Object -ExpandProperty asset | Sort-Object -Unique)
$autoCatalogRefs = @($catalog | Where-Object { $_.delivery -eq 'automatic_cutaway' } | Select-Object -ExpandProperty asset | Sort-Object -Unique)
$integratedCatalogRefs = @($catalog | Where-Object { $_.delivery -eq 'integrated_main_video' } | Select-Object -ExpandProperty asset | Sort-Object -Unique)
foreach($ref in $pageRefs){ Require-File $ref | Out-Null; if($ref -notin $autoCatalogRefs){ $fail += "页面切镜没有标记为已对齐自动切镜 $ref" } }
foreach($ref in $autoCatalogRefs){ if($ref -notin $pageRefs){ $fail += "自动切镜条目没有页面引用 $ref" } }
foreach($ref in $integratedCatalogRefs){ if($ref -in $pageRefs){ $fail += "已整合主片的动作不应再叠加切镜 $ref" } }
foreach($item in $catalog){
  if($item.delivery -eq 'archive_only' -and $item.asset -in $pageRefs){ $fail += "动作档案条目仍被自动叠加 $($item.asset)" }
  if($item.delivery -notin @('automatic_cutaway','integrated_main_video','archive_only')){ $fail += "动作档案 delivery 非法 $($item.id)" }
}
foreach($e in @($coverage.events)){
  if($e.automatic -eq $true -and $e.asset -like 'media/actions/*' -and $e.asset -notin $pageRefs -and $e.status -ne 'integrated_main_video'){ $fail += "coverage 自动事件没有页面引用 $($e.id)" }
}
if(@($coverage.release_blockers).Count -gt 0){ $fail += 'action_coverage.release_blockers 非空' }

if($index -notmatch 'physicalRecut = true') { $fail += '页面没有显式启用 physicalRecut' }
if(!$manifest.physicalRecut.enabled) { $fail += 'BUILD_MANIFEST.physicalRecut 未启用' }
foreach($n in 1..5){ $expected=[double]$manifest.physicalRecut.actualDurations.($n.ToString()); $page=[double]($chapterData | Where-Object n -eq $n).seconds; if([math]::Abs($expected-$page) -gt 0.1){ $fail += "第$n章时长与物理重剪记录不一致" } }
Write-Output "root=$Root"
Write-Output "chapters=$($chapterData.Count)"
Write-Output "action_events=$(@($coverage.events).Count)"
Write-Output "action_catalog=$($catalog.Count)"
Write-Output "action_page_refs=$($pageRefs.Count)"
Write-Output "action_assets=$((Get-ChildItem -LiteralPath (Join-Path $Root 'media/actions') -File -Filter '*.mp4').Count)"
if($fail.Count){ Write-Output 'FAIL'; $fail | ForEach-Object { Write-Output "- $_" }; exit 1 }
Write-Output 'PASS'

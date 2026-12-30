$ErrorActionPreference = 'Stop'
$src = $PSScriptRoot
$utf8 = New-Object System.Text.UTF8Encoding($false)
function Read-Text($p) { [System.IO.File]::ReadAllText($p, [System.Text.Encoding]::UTF8) }

$html = Read-Text (Join-Path $src 'index.html')
$css = Read-Text (Join-Path $src 'style.css')
$three = Read-Text (Join-Path $src 'three.min.js')
$loaders = (Read-Text (Join-Path $src 'tools\meshopt_decoder.js')) + "`n;" + (Read-Text (Join-Path $src 'tools\GLTFLoader.js'))
$models = Read-Text (Join-Path $src 'js\models-data.js')
$parts = @('01-data.js','02-models.js','03-showroom.js','04-track.js','05-drive.js','06-main.js')
$js = ''
foreach ($f in $parts) { $js += (Read-Text (Join-Path $src ('js\' + $f))) + "`n" }

$html = $html.Replace('/*__CSS__*/', $css)
$html = $html.Replace('/*__THREE__*/', $three)
$html = $html.Replace('/*__LOADERS__*/', $loaders)
$html = $html.Replace('/*__MODELS__*/', $models)
$html = $html.Replace('/*__JS__*/', $js)

$out = Join-Path (Split-Path $PSScriptRoot -Parent) 'avtosalon.html'
[System.IO.File]::WriteAllText($out, $html, $utf8)
$len = (Get-Item $out).Length
Write-Output ("Built: " + $out + " (" + [Math]::Round($len/1024) + " KB)")

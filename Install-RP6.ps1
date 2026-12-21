# Install a locally purchased ES-DE APK and stage Afterglow on one USB-connected RP6.
[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory)][string]$Apk,
    [string]$Adb = 'adb'
)
$ErrorActionPreference = 'Stop'
$file = Get-Item -LiteralPath $Apk
if ($file.PSIsContainer -or $file.Extension -ne '.apk') { throw 'Select the official ES-DE Android APK.' }
function Invoke-RetroidAdb {
    $result = & $Adb -d @args
    if ($LASTEXITCODE -ne 0) { throw 'ADB failed. Check USB debugging and connect exactly one authorized USB device.' }
    $result
}
$model = (Invoke-RetroidAdb shell getprop ro.product.model | Out-String).Trim()
if ($model -ne 'Retroid Pocket 6') { throw "Unexpected device: $model" }
$files = 'theme.xml','capabilities.xml','art/harbor.png'
foreach ($name in $files) {
    if (!(Test-Path -LiteralPath (Join-Path $PSScriptRoot $name) -PathType Leaf)) { throw "Missing $name" }
}
if (!$PSCmdlet.ShouldProcess($model,"Install $($file.Name) and stage Afterglow RP6")) { return }
Invoke-RetroidAdb install -R $file.FullName
$target = '/sdcard/ES-DE/themes/afterglow-rp6-es-de'
Invoke-RetroidAdb shell mkdir -p "$target/art"
foreach ($name in $files) {
    $local = Join-Path $PSScriptRoot $name
    Invoke-RetroidAdb push $local "$target/$name"
    $remote = (Invoke-RetroidAdb shell sha256sum "$target/$name" | Out-String).Split(' ')[0]
    if ($remote -ne (Get-FileHash -LiteralPath $local).Hash) { throw "Verification failed for $name" }
}
Write-Output 'Open ES-DE, select internal storage/ROMs and choose Afterglow RP6 in UI Settings.'

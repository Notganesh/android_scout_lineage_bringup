# Read-only diagnostics for a locally connected Scout device.
$ErrorActionPreference = 'Stop'
if (-not (Get-Command adb -ErrorAction SilentlyContinue)) { throw 'Install Android platform-tools and add adb to PATH.' }
$state = adb get-state
if ($LASTEXITCODE -ne 0 -or $state -ne 'device') { throw 'Connect and authorize exactly one Android device.' }
$props = @('ro.product.device','ro.build.type','ro.build.tags','ro.build.fingerprint','ro.build.version.security_patch','ro.vendor.build.security_patch','ro.boot.verifiedbootstate','ro.boot.vbmeta.device_state','ro.boot.veritymode','ro.debuggable')
foreach ($p in $props) { $v = adb shell getprop $p; Write-Output "$p = $v" }
Write-Output "SELinux:"
adb shell getenforce
Write-Output "Google package locations:"
foreach ($p in @('com.google.android.gms','com.android.vending','com.google.android.gsf')) { Write-Output $p; adb shell pm path $p }
Write-Output "Declared attestation and verified boot features:"
adb shell pm list features | Select-String 'attestation|verified_boot|strongbox'
Write-Output "Check Play Protect certification manually in Play Store > Settings > About."
Write-Output "Declared features are not proof of hardware attestation or certification."

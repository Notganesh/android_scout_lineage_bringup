# Scout Play Protect certification qualification

Goal: clean installation with functional Google services and legitimate certification where eligible. No root or identity/attestation spoofing. Certification is determined by Google; CTS success alone does not grant it.

## Reference baseline

- https://github.com/LineageOS/android_device_motorola_lyriq/tree/lineage-24.0
- https://github.com/LineageOS/android_vendor_lineage
- https://source.android.com/docs/compatibility/cts
- https://support.google.com/googleplay/answer/7165974

Lyriq and Scout both use AVB test keys and disable hashtree verification in their device configuration. Do not copy Lyriq rollback indices or partition lists: Scout has a different firmware layout. Lyriq certification has not been independently verified.

## Qualification gates

1. Record resolved source revisions with `repo manifest -r`; confirm the actual Scout device tree remote (the existing manifest uses motorola-scout, not Notganesh).
2. Verify the OTA signing certificate and target-files signing against the intended project release keys. Never publish private keys.
3. Audit GApps integration, privileged permissions and setup wizard on a clean install.
4. Record build type, tags, security patch, SELinux state, bootloader state and verity state. Run CTS and VTS against the matching Android release and investigate failures.
5. Record Play Store > Settings > About > Play Protect certification on a clean, unrooted installation. Do not publish account identifiers or attestation material.
6. If uncertified, investigate official Google eligibility and certification requirements. Do not advertise certification until independently verified.

Never relock Scout's bootloader on the current custom ROM. AVB and verity changes require separate device-specific qualification and a recovery plan.

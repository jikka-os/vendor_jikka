#!/usr/bin/env bash
set -euo pipefail
# Unpack PrebuiltGmsCoreVic.apk from vendor/gms EROFS APEX (needed for Linux 4.14 kernels without EROFS)
DIR="$(cd "$(dirname "$0")" && pwd)"
TOP="$(cd "$DIR/../../.." && pwd)"
APEX="$TOP/vendor/gms/apex/com.google.android.gmssystem.prodvic.apex"
TMP="$(mktemp -d)"
trap 'sudo umount "$TMP/mnt" 2>/dev/null || true; rm -rf "$TMP"' EXIT
unzip -q "$APEX" apex_payload.img -d "$TMP"
mkdir -p "$TMP/mnt"
sudo mount -o loop,ro "$TMP/apex_payload.img" "$TMP/mnt"
cp "$TMP/mnt"/priv-app/PrebuiltGmsCoreVic*/PrebuiltGmsCoreVic.apk "$DIR/PrebuiltGmsCoreVic.apk"
echo "Extracted $DIR/PrebuiltGmsCoreVic.apk"

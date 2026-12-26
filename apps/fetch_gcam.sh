#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
curl -fL -A "Mozilla/5.0" \
  -e "https://www.celsoazevedo.com/files/android/google-camera/dev-bsg/f/dl424/" \
  -o "$DIR/BSGGCam.apk" \
  "https://1-dontsharethislink.celsoazevedo.com/file/filesc/MGC_9.4.103_V43_snap.apk"
echo "Downloaded $DIR/BSGGCam.apk"

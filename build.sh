#!/usr/bin/env bash
set -Eeuo pipefail

if [[ "$(id -u)" -ne 0 ]]; then
  echo "Run this script as root: sudo ./build.sh" >&2
  exit 1
fi

lb clean --purge || true
lb config \
  --distribution trixie \
  --architectures amd64 \
  --binary-image iso-hybrid \
  --bootloaders grub-efi \
  --archive-areas "main contrib non-free-firmware" \
  --debian-installer false \
  --apt-recommends true \
  --memtest none \
  --iso-application "Archist OS 8" \
  --iso-publisher "Archist Project" \
  --iso-volume "ARCHIST_8"

lb build

iso="$(find . -maxdepth 1 -type f -name '*.iso' -printf '%f\n' | sort | tail -n1)"
if [[ -z "$iso" ]]; then
  echo "Build completed but no ISO was found." >&2
  exit 1
fi
sha256sum "$iso" | tee "$iso.sha256"
echo "Created: $iso"

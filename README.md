# Archist OS 8

Archist OS 8 is an independent Debian-based Linux distribution with a Windows-inspired desktop experience. It is not Microsoft Windows and does not contain Windows system files.

## Current build

- Debian 13 (Trixie), amd64 live ISO with UEFI boot support.
- XFCE desktop, LightDM login, NetworkManager networking.
- XFCE Whisker application menu and taskbar profile, with delayed panel startup.
- Arc Dark GTK theme and Papirus Dark icons.
- Calamares plus Debian's `calamares-settings-debian` integration and installer launcher.
- Synaptic-based Software Center launcher and XFCE System Settings launcher.
- Firmware and utility packages for common Wi-Fi, graphics, audio, Bluetooth, storage and printer hardware.

## Installation and testing status

The Calamares framework and Debian integration are included in the image, but a complete clean-disk installation and first-boot test have **not yet been verified**. The taskbar, Start Menu, theme, installer flow, hardware support and performance also require a real UEFI virtual-machine test before this image is considered release-ready. Always back up data before installing and do not select a disk containing data you need to keep.

## Local build

On Debian 13 with root/sudo access:

```bash
sudo apt update
sudo apt install -y live-build debootstrap squashfs-tools xorriso grub-efi-amd64-bin
git clone https://github.com/cmddllc/Archist-8.git
cd Archist-8
sudo ./build.sh
```

The generated ISO is written to the repository root.

## GitHub Actions

Push to `main` or manually run **Build Archist OS 8 ISO**. The workflow uploads the ISO as an Actions artifact and validates the UEFI boot record.

## Target

- amd64 / x86_64
- UEFI firmware
- 4 GB RAM target (performance depends on hardware)

## Release gate

A release candidate must pass all of these checks:
1. UEFI live boot to the desktop.
2. Taskbar, Whisker Start Menu, system tray, audio and clock load correctly.
3. Calamares launches and completes installation to a blank test disk.
4. Installed system boots from its own EFI boot entry.
5. Network, audio, display resolution, USB and power controls work.
6. Idle and normal-use memory/performance are acceptable on a 4 GB VM.
7. ISO checksum and installation instructions are published.

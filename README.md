# Archist OS 8

Archist OS 8 is an independent Debian-based Linux distribution with a Windows-inspired desktop experience. It is not Microsoft Windows and does not contain Windows system files.

## First milestone
A reproducible 64-bit UEFI live ISO using Debian 13 (Trixie), XFCE, LightDM and NetworkManager. This first image is a live desktop; an installer will be added after boot testing.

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
Push to `main` or manually run **Build Archist OS 8 ISO**. The workflow uploads the ISO as an Actions artifact.

## Target
- amd64 / x86_64
- UEFI firmware
- 4 GB RAM target (performance depends on hardware)

## Status
Early development. The ISO must pass a UEFI virtual-machine boot test before it is described as bootable or installation-ready.

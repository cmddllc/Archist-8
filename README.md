# Archist OS — Archist 8

**Archist 8** is an independent 64-bit Linux desktop distribution project. The goal is a polished, Windows-10-inspired desktop with a light frosted-glass visual direction, a familiar taskbar/start-menu workflow, and practical support for selected Windows applications.

> Early development scaffold: no release ISO has been built or published yet.

## Build target

- Debian 13 (Trixie), amd64
- UEFI-capable hybrid ISO for USB boot
- KDE Plasma desktop (custom Archist theme is in progress)
- NetworkManager, Firefox ESR and everyday utilities
- Wine and Winetricks for selected Windows applications

Archist is Linux-based, not Windows. Wine compatibility varies; some Windows applications, drivers, anti-cheat systems and DRM-protected software will not work.

## Build with GitHub Actions

Open **Actions → Build Archist 8 ISO → Run workflow**. The workflow builds an ISO and uploads it as the `archist-8-iso` artifact for 14 days.

## Status

- [x] Initial Debian live-build configuration
- [x] Automated ISO workflow
- [ ] Archist desktop theme, icons and wallpaper
- [ ] Installer partitioning and GPT/UEFI validation
- [ ] Hardware and application compatibility testing
- [ ] Release ISO

## USB boot

Write the generated ISO to a USB drive with Rufus or balenaEtcher. This erases the USB drive. Back up important files first. GPT installation behavior must be validated before describing the installer as production-ready.

# SWG Infinity Proton

Custom Proton build and installer for SWG Infinity on Steam Deck and Linux
desktops, including Fedora KDE Plasma. It installs the official launcher,
WebView2 runtime, Proton runner, and a ready-to-use Steam shortcut.

## Install

On Fedora KDE Plasma, install Steam using RPM Fusion or Flathub, start it once,
sign in, and then exit Steam completely. Install the required tools and run the
installer from Konsole:

```bash
sudo dnf install curl python3 tar xz procps-ng
bash -c "$(curl -fsSL https://raw.githubusercontent.com/hoak2/SWG-infinity-proton/main/install.sh)"
```

The installer supports both native Steam and the Flatpak (`com.valvesoftware.Steam`).
If both are installed, it prefers native Steam. On Steam Deck, open Konsole in
Desktop Mode and run the same installer command:

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/hoak2/SWG-infinity-proton/main/install.sh)"
```

Complete the official setup at its default location, close it, then return to
Konsole and press Enter. Start **SWG Infinity** from Steam.

On Fedora KDE Plasma Wayland, the shortcut clears `WAYLAND_DISPLAY` so the
launcher uses XWayland. Steam must be fully closed before running the installer;
the script reopens it when needed.

For a clean reinstall, see [UNINSTALL.md](UNINSTALL.md).

## How it works

`install.sh` downloads and verifies the prebuilt Proton and WebView2 release
assets from the upstream `Einharr/SWG-infinity-proton` project.
`install-deck.sh` installs them, runs the official launcher setup in a
dedicated prefix, detects native or Flatpak Steam, and creates the Steam
shortcut.

The shortcut uses `SWG-Proton-1-test1` and these Launch Options (the installer
substitutes the actual home directory). On SteamOS, the installer also adds
the Gamescope compatibility setting:

```text
WAYLAND_DISPLAY= WEBVIEW2_ADDITIONAL_BROWSER_ARGUMENTS="--disable-gpu --disable-gpu-compositing --disable-features=Vulkan" WEBVIEW2_BROWSER_EXECUTABLE_FOLDER="Z:\home\user\.local\share\swg-infinity\webview2-fixed" WINEDLLOVERRIDES="mscoree,mshtml=" %command%
```

## Build

Requires Linux or WSL2, Docker/Podman, Git, `tar`, and `xz`.

```bash
bash ./build.sh
```

The runner, checksum, and build metadata are written to `dist/`.

## Files

- `build.sh`, `patches/` — reproducible Proton build.
- `install.sh`, `install-deck.sh` — download and Deck installation.
- `steam-shortcut.py` — Steam shortcut configuration.
- `UNINSTALL.md` — complete removal and clean reinstall.
- Upstream GitHub Releases — prebuilt Proton and WebView2 assets.

## License

Repository code is MIT-licensed. Bundled components retain their upstream
licenses; see [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

# CachyOS/Arch Dotfiles

Personal configuration files for a fresh **Arch Linux** or **CachyOS** setup (no desktop environment installed).

> **Version note:** This is not the final version of my config files and they will be updated over time.

## Disclaimer & Support

You will need to edit the `config.conf` files for your personal use. I edited them so they work for my setup, so some of the keybinds might not be familiar to you. You will also need to edit `xkb_rules_layout` from `de` to your keyboard layout, update the monitor rules at the bottom of the file since your setup will probably be different, and change `/home/jdkxou/.config/mango/snip.sh` to your own path.

If you run into any issues or need help:

* **Discord:** Send me a friend request — my user is `jdkxou`
* **TikTok:** Send me a message — my name is `jdkxoutech` (or comment under my TikTok post)
* **Reddit:** Send me a message request under my post or under my user `Primary_Constant6314`

## Table of Contents

* [Disclaimer & Support](#disclaimer--support)
* [Overview](#overview)
* [Post-Install Setup (No Desktop Environment)](#post-install-setup-no-desktop-environment)
  * [1. Install Core Packages](#1-install-core-packages)
  * [2. Start MangoWM & Launch Apps](#2-start-mangowm--launch-apps)
  * [3. Download & Copy Configs](#3-download--copy-configs)
* [Important Keybinds](#important-keybinds)
* [Credits & Licenses](#credits--licenses)
* [My License](#my-license)

## Overview

This repository contains configuration files for my **MangoWM**, **Kitty**, **Rofi**, **Yazi**, **Vesktop**, **swaybg**, **swaylock**, **fontconfig**, and my wallpapers.

## Post-Install Setup (No Desktop Environment)

### 1. Install Core Packages

After completing a minimal Arch or CachyOS install (without a desktop environment) and booting into your TTY/session, update your system and install the main packages:

```bash
sudo pacman -Syu mangowm kitty rofi yazi swaybg cliphist mako polkit-gnome swayidle swaylock grim slurp
```

Install `yay` (AUR helper):

```bash
sudo pacman -S --needed git base-devel
git clone https://aur.archlinux.org/yay.git
cd yay
makepkg -si
```

Install Vesktop from the AUR:

```bash
yay -S vesktop-bin
```

### 2. Start MangoWM & Launch Apps

Right after installing the packages (and after every reboot or new login):

1. Log in normally in the **TTY**.
2. Type `mango` and press **Enter** to start MangoWM.
3. Then type your password into `swaylock` again.
4. Once you're in MangoWM, press **`SUPER + Space`** to open Rofi and find/launch your apps—such as **`kitty`** or your **browser of choice**—then continue with the remaining steps below.

> **Keyboard layout note:** `mango/config.conf` currently sets `xkb_rules_layout=de`. Make sure you manually change the keyboard layout in your config to match your own language/layout.

### 3. Download & Copy Configs

No Git commands required:

1. On GitHub, click **Code** → **Download ZIP**.
2. Extract the downloaded ZIP file.
3. Open your file manager (such as Yazi) or terminal and copy each folder into the `.config` folder. If you are using Yazi, press `.` to show hidden files.
4. After adding all the folders into the `.config` folder, put the `tokyo-night-transparent.theme.css` file into the themes folder inside your Vesktop config folder.
5. Now you have my configs—if it didn't already auto-load, press **`SUPER + R`** to refresh MangoWM.
6. If you want to change the wallpaper, just drop your image into the `wallpaper` folder in `.config`, then go into the config file of `swaylock` or `mango` and change the name from `hollow-knight.png` to `yourwallpaper.png` (or `.jpg`).

## Important Keybinds

| Action | Keybind | Notes |
| :--- | :--- | :--- |
| **App Launcher (Rofi)** | `SUPER + Space` | `rofi -show drun -show-icons` |
| **Terminal** | `SUPER + W` | Opens `kitty` |
| **File Manager** | `SUPER + Y` | Opens `yazi` inside `kitty` |
| **Browser** | `SUPER + S` | Opens `firefox` |
| **Discord Client** | `SUPER + D` | Opens `vesktop` |
| **Neovim** | `SUPER + X` | Opens `kitty nvim` |
| **Steam** | `SUPER + C` | Opens `steam` |
| **Sober** | `SUPER + A` | Runs Flatpak `org.vinegarhq.Sober` |
| **Screenshot / Snip** | `SUPER + E` | Runs `snip.sh` |
| **Lock Screen** | `SUPER + L` | Runs `swaylock -f` |
| **Reload MangoWM Config** | `SUPER + R` | Reloads `config.conf` |
| **Close Window** | `SUPER + Q` | Kills focused client |
| **Quit MangoWM** | `SUPER + M` | Exits compositor |
| **Reboot** | `SUPER + SHIFT + O` | `systemctl reboot` |
| **Power Off** | `SUPER + SHIFT + P` | `systemctl poweroff` |
| **Focus Window (Dir)** | `ALT + Left/Right/Up/Down` | Directional focus |
| **Move Window (Tile/Layout)** | `SUPER + SHIFT + Left/Right/Up/Down` | `move_client` |
| **Toggle Fullscreen / Floating / Maximize** | `SUPER + F` / `ALT + \` / `ALT + A` | Window state toggles |
| **Toggle Scratchpad** | `ALT + Z` | `toggle_scratchpad` |
| **Switch to Tag 1–9** | `CTRL + 1` to `CTRL + 9` | View tag `1`–`9` |
| **Move Window to Tag 1–9** | `ALT + 1` to `ALT + 9` | Moves active window to tag `1`–`9` |
| **Prev / Next Tag** | `SUPER + Left` / `SUPER + Right` | `viewtoleft` / `viewtoright` |
| **Workspace Overview** | `SUPER + Tab` | `toggleworkspaceoverview,all` |
| **Switch Layout** | `SUPER + N` | Cycles layout |
| **Focus Left / Right Monitor** | `ALT + SHIFT + Left/Right` | `focusmon` |
| **Send Window to Left / Right Monitor** | `SUPER + ALT + Left/Right` | `tagmon` |
| **Move / Resize Window (Mouse)** | `SUPER + Left / Right Click` | Drag to move or resize |

## Credits & Licenses

* **Wallpapers (`wallpaper/hollow-knight.png` & `wallpaper/hollow.jpg`):** Both are sourced from [harilvfs/wallpapers](https://github.com/harilvfs/wallpapers). *Hollow Knight* artwork belongs to its respective rights holders/artist.
* **Yazi Tokyo Night Moon Flavor (`yazi/flavors/tokyonight-moon.yazi/`):** Source: [ojas-bhagavath/tokyonight](https://github.com/ojas-bhagavath/tokyonight/tree/main). Includes `LICENSE`, `LICENSE-tmtheme` (Apache License 2.0), and `README.md`.
* **Vesktop / Vencord Theme (`themes/tokyo-night-transparent.theme.css`):** Modified from [k-g-j/tokyo-night-discord-theme](https://github.com/k-g-j/tokyo-night-discord-theme/blob/main/tokyo-night.theme.css).
* **Core Packages & Upstream Projects:** All upstream open-source projects belong to their respective authors under their own licenses:
  * **MangoWM:** [DreamMaoMao/mango](https://github.com/DreamMaoMao/mango)
  * **Kitty:** [kovidgoyal/kitty](https://github.com/kovidgoyal/kitty)
  * **Rofi:** [davatorium/rofi](https://github.com/davatorium/rofi)
  * **Yazi:** [sxyazi/yazi](https://github.com/sxyazi/yazi)
  * **swaybg:** [swaywm/swaybg](https://github.com/swaywm/swaybg)
  * **swaylock:** [swaywm/swaylock](https://github.com/swaywm/swaylock)
  * **swayidle:** [swaywm/swayidle](https://github.com/swaywm/swayidle)
  * **cliphist:** [sentriz/cliphist](https://github.com/sentriz/cliphist)
  * **mako:** [emersion/mako](https://github.com/emersion/mako)
  * **polkit-gnome:** [GNOME/policykit-gnome](https://gitlab.gnome.org/Archive/policykit-gnome)
  * **grim:** [emersion/grim](https://gitlab.freedesktop.org/emersion/grim)
  * **slurp:** [emersion/slurp](https://gitlab.freedesktop.org/emersion/slurp)
  * **Vesktop:** [Vencord/Vesktop](https://github.com/Vencord/Vesktop)
  * **yay:** [Jguer/yay](https://github.com/Jguer/yay)

## My License

This repository's own configurations/files are licensed under the **GNU General Public License v3.0 (GPLv3)**.

If you upload or share this, **you do not need to credit me**, as long as it remains **open source** (and still respects any licenses/credits required by upstream projects or third-party files included in the repo).

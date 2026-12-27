# MangoWM Controls Cheatsheet

A complete reference of the keybinds, mouse controls, and trackpad gestures from `mango/config.conf`.

> **Keyboard layout note:** `mango/config.conf` currently sets `xkb_rules_layout=de`. If you use a different keyboard layout, update that line in your config to match your language/layout.

---

## Apps & System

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
| **Screenshot / Snip** | `SUPER + E` | Runs `snip.sh` *(update the path in `config.conf` to your username)* |
| **Lock Screen** | `SUPER + L` | Runs `swaylock -f` |
| **Reload MangoWM Config** | `SUPER + R` | Reloads `config.conf` |
| **Close Window** | `SUPER + Q` | Kills focused client |
| **Quit MangoWM** | `SUPER + M` | Exits compositor |
| **Reboot** | `SUPER + SHIFT + O` | `systemctl reboot` |
| **Power Off** | `SUPER + SHIFT + P` | `systemctl poweroff` |

## Window Focus, Movement & State

| Action | Keybind | Notes |
| :--- | :--- | :--- |
| **Focus Window (Dir)** | `ALT + Left/Right/Up/Down` | Directional focus |
| **Move Window (Tile/Layout)** | `SUPER + SHIFT + Left/Right/Up/Down` | `move_client` |
| **Move Window by Pixels** | `CTRL + SHIFT + Left/Right/Up/Down` | Moves by `50px` |
| **Resize Window by Pixels** | `CTRL + SUPER + Left/Right/Up/Down` | Resizes by `50px` |
| **Toggle Fullscreen** | `SUPER + F` | `togglefullscreen` |
| **Toggle Fake Fullscreen** | `ALT + SHIFT + F` | `togglefakefullscreen` |
| **Toggle Maximize** | `ALT + A` | `togglemaximizescreen` |
| **Toggle Floating** | `ALT + \` | `togglefloating` |
| **Toggle Scratchpad** | `ALT + Z` | `toggle_scratchpad` |
| **Minimize Window** | `SUPER + I` | `minimized` |
| **Restore Minimized** | `SUPER + SHIFT + I` | `restore_minimized` |
| **Toggle Global** | `SUPER + G` | `toggleglobal` |
| **Toggle Overlay** | `SUPER + O` | `toggleoverlay` |

## Workspaces (Tags) & Monitors

| Action | Keybind | Notes |
| :--- | :--- | :--- |
| **Switch to Tag 1–9** | `CTRL + 1` to `CTRL + 9` | View tag `1`–`9` |
| **Move Window to Tag 1–9** | `ALT + 1` to `ALT + 9` | Moves active window to tag `1`–`9` |
| **Prev / Next Tag** | `SUPER + Left` / `SUPER + Right` | `viewtoleft` / `viewtoright` |
| **Prev / Next Tag (Bring Window)** | `CTRL + Left` / `CTRL + Right` | `viewtoleft_have_client` / `viewtoright_have_client` |
| **Send Window to Prev / Next Tag** | `CTRL + ALT + Left` / `CTRL + ALT + Right` | `tagtoleft` / `tagtoright` |
| **Workspace Overview** | `SUPER + Tab` | `toggleworkspaceoverview,all` |
| **Overview Cycle Next** | `ALT + Tab` | `overcircle,next` |
| **Focus Left / Right Monitor** | `ALT + SHIFT + Left/Right` | `focusmon` |
| **Send Window to Left / Right Monitor** | `SUPER + ALT + Left/Right` | `tagmon` |

## Layouts, Scroller, Dwindle & Gaps

| Action | Keybind | Notes |
| :--- | :--- | :--- |
| **Switch Layout** | `SUPER + N` | Cycles layout |
| **Scroller Set Proportion 1.0** | `ALT + E` | `set_proportion,1.0` |
| **Scroller Cycle Proportion** | `ALT + X` | `switch_proportion_preset` (`0.5, 0.8, 1.0`) |
| **Scroller Stack (Dir)** | `ALT + SUPER + CTRL + Left/Right/Up/Down` | `scroller_stack` |
| **Dwindle Toggle Split Dir** | `ALT + SHIFT + Return` | `dwindle_toggle_split_direction` |
| **Increase Gaps** | `SUPER + SHIFT + X` | `incgaps,1` |
| **Decrease Gaps** | `SUPER + Z` | `incgaps,-1` *(note: remove the leading `+` in `config.conf` if needed)* |
| **Toggle Gaps** | `SUPER + SHIFT + R` | `togglegaps` |

## Mouse & Trackpad Gestures

| Action | Input | Notes |
| :--- | :--- | :--- |
| **Move Window** | `SUPER + Left Click` | Drag to move |
| **Toggle Maximize** | `SUPER + Middle Click` | `togglemaximizescreen,0` |
| **Resize Window** | `SUPER + Right Click` | Drag to resize |
| **Prev / Next Tag (With Window)** | `SUPER + Scroll Up / Down` | Axis scroll binding |
| **Focus Window (Dir)** | `3-Finger Swipe Left/Right/Up/Down` | Directional focus |
| **Prev / Next Tag (With Window)** | `4-Finger Swipe Right / Left` | `viewprev_have_client` / `viewnext_have_client` |
| **Enter / Leave Workspace Overview** | `4-Finger Swipe Up / Down` | `enterworkspaceoverview` / `leaveworkspaceoverview` |

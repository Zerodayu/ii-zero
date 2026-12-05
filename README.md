<p align="left">
  <img alt="header" src="https://shieldcn.dev/header/gradient.svg?title=ii-zero&amp;subtitle=Illogical+Impulse-end4+dots+with+my+Hyprland+configs&amp;logo=archlinux&amp;mode=dark&amp;align=left&amp;font=fira-code" />
</p>

([Illogical Impulse — end4](https://github.com/end-4/dots-hyprland))

### — Contents

* [Features](#-features)
* [Installation](#-installation)
* [Usage](#-usage)

---

<p align="center">
  <img alt="home" src="public/home.png" />
</p>

<p align="center">
  <img alt="settings" src="public/settings.png" />
</p>

<p align="center">
  <img alt="lockscreen" src="public/lockscreen.png" />
</p>

<p align="center">
  <img alt="code" src="public/code.png" />
</p>

### — Features

#### `Hyprland configs`

| | end4 | ii-zero |
| --- | --- | --- |
| **Windows** | solid | translucent |
| **Animations** | many curves & effects | simple easing |
| **Blur** | minimal | strong |
| **Keybinds** | default end4 | defaults + extras (see below) |
| **Scratchpad** | default | tighter gaps |

#### `Added / changed keybinds`

| Keybind | Action |
| --- | --- |
| `SUPER + ALT + Return` | Launch tmux |
| `SUPER + SHIFT + [1-0]` | Send window to workspace |
| `CAPS + Space + n` | Insert name |
| `CAPS + Space + e` | Insert email |
| `CAPS + Space + p` | Insert password |

> `SUPER+SHIFT+num` replaces end4's `SUPER+ALT+num` for sending windows to workspaces.
> Numpad variants also bound.

#### `App configs`

| App | Config |
| --- | --- |
| **Opencode** | `"theme": "system"` — follows illogical impulse light/dark theme |
| **LazyVim** | Reads generated colors from `~/.local/state/quickshell/user/generated/colors.json` — dynamic Material You palette |
| **Tmux** | Fish shell, vi keys, prefix `C-Space`, window management via `M-[1-9]`, dynamic status bar |
| **Fish** | Custom utility functions — see below |
| **XCompose** | Custom autofill for name/email/password (user preference) |
| **Vencord** | Matugen-generated local theme `~/.config/Vencord/themes/vencord.theme.css`. Run `bash ~/.cache/ii-zero/install.sh --matugen`, run matugen once, enable `vencord.theme.css` in Settings → Vencord → Themes |

#### `Fish commands`

| Command | Action |
| --- | --- |
| `???` | Show available ii-zero commands |
| `n <file-or-dir>` | Quick nvim open (with cd for directories) |
| `ttyedit` | Edit and reload <getty@tty1.service> |
| `install-xcompose` | Copy .XCompose and set XCOMPOSEFILE |
| `matugen-patch` | Patch matugen config with nvim + vencord templates |
| `install-end4-pC` | Clone and start end4-pC quickshell config |
| `oc` | alias for opencode |
| `fish-reload` | Reload fish config |

---

### — Installation

```bash
# Clone
git clone https://github.com/Zerodayu/ii-zero.git ~/.cache/ii-zero

# Install all configs
bash ~/.cache/ii-zero/install.sh
```

#### `Selective install`

```bash
bash ~/.cache/ii-zero/install.sh --fish
bash ~/.cache/ii-zero/install.sh --nvim-plugin
bash ~/.cache/ii-zero/install.sh --tmux
bash ~/.cache/ii-zero/install.sh --opencode
bash ~/.cache/ii-zero/install.sh --fastfetch
bash ~/.cache/ii-zero/install.sh --xcompose
bash ~/.cache/ii-zero/install.sh --matugen
bash ~/.cache/ii-zero/install.sh --hyprland

# multiple at once
bash ~/.cache/ii-zero/install.sh --fish --tmux
```

#### `What it does`

| Config | Method | Backup? |
| --- | --- | --- |
| hyprland | symlink → `~/.config/hypr/custom` | yes |
| fish | append source line to `config.fish` | no |
| nvim-plugin | symlink → `~/.config/nvim/lua/plugins` | yes |
| tmux | symlink → `~/.config/tmux` | no |
| opencode | symlink → `~/.config/opencode` | no |
| fastfetch | symlink → `~/.config/fastfetch` | no |
| xcompose | copy `.XCompose` to `~/.XCompose` | no |
| matugen | copies templates + patches config.toml | no |

#### `Post-install`

1. **Hyprland**: run `hyprctl reload`
2. **XCompose**: edit `~/.XCompose` and replace placeholders (`NAME_PLACEHOLDER`, `EMAIL_PLACEHOLDER`, `PASSWORD_PLACEHOLDER`), then relogin
3. **Matugen**: run `matugen-patch` in fish to apply the nvim + vencord templates
4. **end4-pC** (optional): run `install-end4-pC` in fish to install [pctrade/end4-pC](https://github.com/pctrade/end4-pC) quickshell config

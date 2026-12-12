# HyDE user configuration

These files are the user-maintained HyDE inputs, kept separate from HyDE's installed and generated defaults.

| Repository file | Active path |
| --- | --- |
| `hypr/hyprland.lua` | `~/.config/hypr/hyprland.lua` |
| `hypr/local_bindings.lua` | `~/.config/hypr/local_bindings.lua` |
| `hypr/local_window_rules.lua` | `~/.config/hypr/local_window_rules.lua` |
| `hypr/hypridle.conf` | `~/.config/hypr/hypridle.conf` |
| `waybar/config.jsonc` | `~/.config/waybar/config.jsonc` |
| `waybar/user-style.css` | `~/.config/waybar/user-style.css` |

The active paths are symlinks into this directory. HyDE-owned files under `~/.local/share` and generated theme/cache files remain managed by HyDE and are intentionally not copied here.

Some settings are machine-specific (monitor name/mode and the idle dim helper path); adapt those when deploying on another machine.

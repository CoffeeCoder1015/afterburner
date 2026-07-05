# 🔥 Afterburner

A dead-simple CLI tool for switching NVIDIA Jetson boards between **desktop** and **headless** mode on the fly — without changing boot defaults.

Stop the GUI when you need every last megabyte of RAM for inference or training. Bring it back when you need a monitor again. One command, instant effect, no reboot.

## Why

The Jetson desktop environment (X11/Wayland, display manager, compositor, etc.) can eat hundreds of megabytes of RAM. When you're running models or containers that need every byte, that overhead hurts. Afterburner lets you shed it in one command and get it back just as easily.

- **No reboot required** — switches happen live via `systemctl isolate`.
- **Non-destructive** — your boot default stays exactly as-is. The change only lasts for the current boot.
- **Zero dependencies** — pure Bash + systemd. Nothing to install beyond the script itself.

## Usage

```
afterburner <command>
```

| Command | Alias | What it does |
|---------|-------|--------------|
| `status` | — | Show current systemd target, memory usage, and top processes |
| `headless` | `boost` | Stop the desktop / GUI for this boot (reclaim RAM) |
| `desktop` | `cruise` | Bring the desktop / GUI back for this boot |
| `help` | `-h`, `--help` | Print usage info |

### Examples

```bash
# Check current state and memory
afterburner status

# Kill the GUI and free up RAM ("boost" mode)
afterburner boost

# Bring the desktop back ("cruise" mode)
afterburner cruise
```

> **Note:** `headless` and `desktop` require root. Afterburner will automatically re-exec with `sudo` if needed.

## Install

```bash
git clone <repo-url>
cd afterburner
bash install.sh
```

This copies the `afterburner` script to `/usr/local/bin/` (requires sudo). You can override the destination:

```bash
PREFIX=/opt BINDIR=/opt/bin bash install.sh
```

## Uninstall

```bash
bash uninstall.sh
```

Removes `afterburner` from `/usr/local/bin/` (or wherever you installed it). Same `PREFIX`/`BINDIR` overrides apply.

## How it works

Afterburner is a thin wrapper around two `systemctl isolate` calls:

- **`headless`** → `systemctl isolate multi-user.target` — drops the graphical stack while keeping all non-GUI services running.
- **`desktop`** → `systemctl isolate graphical.target` — brings the display manager and desktop back up.

Neither command changes `systemctl get-default`, so your next reboot behaves exactly as before.

## Requirements

- A Linux system running **systemd** (designed for NVIDIA Jetson boards, but works on any systemd-based distro).
- Bash 4+.

## License

See repository for license details.

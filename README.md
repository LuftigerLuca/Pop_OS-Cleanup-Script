# Pop!_OS Cleanup Script 🧹

A simple shell script to free up disk space on Pop!_OS (and other Ubuntu-based distros) with a single command.

## What it does

- **APT** – removes unused packages and clears the package cache
- **Flatpak** – uninstalls unused runtimes
- **Systemd Journal** – deletes log entries older than 2 weeks
- **Trash** – empties `~/.local/share/Trash`

## Usage

```bash
chmod +x cleanup.sh
./cleanup.sh
```

> Requires `sudo` for APT and journal cleanup. You will be prompted for your password.
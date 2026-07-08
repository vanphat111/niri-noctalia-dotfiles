# niri-noctalia-dotfiles

My personal dotfiles for the Niri scrollable-tiling window manager and Noctalia.

## Structure

* `niri/`: Configuration files for the Niri window manager.
* `noctalia/`: Configuration and plugin files for Noctalia.
* `setup.sh`: Automated script to deploy symlinks and backup existing configurations.

## Installation

To clone the repository and automatically set up the symlinks to your `~/.config` directory, run the following commands:

```bash
git clone https://github.com/vanphat111/niri-noctalia-dotfiles.git 
cd niri-noctalia-dotfiles
chmod +x setup.sh
./setup.sh
```

## Features of setup.sh

- Checks if correct symlinks already exist to prevent redundant operations.
- Automatically detects existing configurations and backs them up as .bak_[timestamp] before creating new links.
- Works independently of the execution path.
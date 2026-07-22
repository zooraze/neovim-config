# Neovim Configuration

A compact [LazyVim](https://github.com/LazyVim/LazyVim) configuration with:

- a transparent VS Code Dark Modern-inspired theme;
- a restrained, high-contrast Lualine statusline;
- a fullscreen Snacks file picker;
- full terminal mouse support.

## Requirements

- Neovim 0.11 or newer
- Git
- `fd` and `rg`
- a terminal configured with a Nerd Font and true-color support

## Install on Windows

Back up any existing Neovim configuration, then run:

```powershell
git clone https://github.com/zooraze/neovim-config "$env:LOCALAPPDATA\nvim"
nvim
```

Lazy will install the pinned plugins on first launch.

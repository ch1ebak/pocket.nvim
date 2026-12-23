# POCKET.NVIM
A minimal, portable, Neovim configuration.
![](https://raw.githubusercontent.com/ch1ebak/pocket.nvim/refs/heads/main/screenshots/pocketnvim_02.png)


## About
> [!WARNING]
> 0.12 required

This is by no means a minimal config nor is it meant to be. I started this config because I wanted to see how many plugins I use could be replaced with Neovim's native functions.


## Features
- [x] Sane defaults (according to me anyway)
- [x] Treesitter
- [x] Custom statusline
  - Inspired by [Custom Neovim Statusline](https://nuxsh.is-a.dev/blog/custom-nvim-statusline.html)
- [x] Custom tabline
  - Matches the default neovim theme
- [x] Transparency
- [X] Autoclose
- [x] LSP
  - [x] Lua-ls
  - [x] Harper
- [X] Completion
- [X] Snippets
- [x] Folding
- [X] Sessions
- [X] Better search
  - Pretty much just this: [Native Fuzzy Finder in Neovim With Lua and Cool Bindings - DEV Community](https://dev.to/cherryramatis/native-fuzzy-finder-in-neovim-with-lua-and-cool-bindings-1mn5)


## Requirements
- Neovim
- ripgrep
- fd


## Usage

### Clone as the main configuration
```
git clone --depth 1 https://github.com/ch1ebak/pocket.nvim ~/.config/nvim/
```

### Clone as a backup configuration
- Clone the repository to the .config folder.
```
git clone --depth 1 https://github.com/ch1ebak/pocket.nvim ~/.config/pocket.nvim/
```
- Launch
```
nvim --clean -u ~/.config/pocket.nvim/init.lua

# or

NVIM_APPNAME=pocket.nvim nvim
```

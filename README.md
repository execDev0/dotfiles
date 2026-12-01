# Dotfiles

Personal editor configuration files used on Linux and WSL2 for university coursework. Configurations will be updated over time as workflows evolve.

## Editors & Tools

- **Neovim** (latest / source build) — configured via `.config/nvim/init.lua` and `.config/nvim/nvim-pack-lock.json`
- **Emacs (`emacs-nox`)** — configured via `.emacs.d/init.el`

## Repository Layout

- `.config/nvim/init.lua` — Neovim settings, `clangd` LSP setup, and `nvim-autopairs`
- `.config/nvim/nvim-pack-lock.json` — pinned plugin revisions
- `.emacs.d/init.el` — Emacs UI, `gruber-darker-theme` theme, `electric-pair-mode`, backup settings, and C helpers

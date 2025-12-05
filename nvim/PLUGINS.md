# Neovim Plugins List

This document lists all plugins configured in your Neovim setup, including those from LazyVim and custom configurations.

## Core Framework

### LazyVim
- **LazyVim/LazyVim** - Main framework providing a collection of plugins and configurations for Neovim
- **folke/lazy.nvim** - Plugin manager that loads all other plugins

## Language Support

### TypeScript/JavaScript
- **jose-elias-alvarez/typescript.nvim** - Enhanced TypeScript support with organize imports and rename file
- **LazyVim extras: lang.typescript** - Full TypeScript/JavaScript development setup

### JSON
- **LazyVim extras: lang.json** - JSON language support with schemastore

### Go
- Treesitter parser for Go (configured in extras.lua)

### Python
- **pyright** (via LSP) - Python language server

### C/C++
- **clangd** (via LSP) - C/C++ language server with UTF-16 offset encoding
- **p00f/clangd_extensions.nvim** - Extended clangd features (currently disabled)

### Dart/Flutter
- **akinsho/flutter-tools.nvim** - Flutter development tools including:
  - Widget guides
  - Closing tag hints
  - Dev log viewer
  - LSP integration
  - Outline view

### QML
- **peterhoeg/vim-qml** - QML syntax highlighting

## AI/Coding Assistant

### Avante
- **yetone/avante.nvim** - AI coding assistant with OpenAI integration
  - Configured to use local OpenAI-compatible endpoint
  - Model: qwen2.5-coder-14b-instruct
  - Supports image pasting via img-clip.nvim
  - Markdown rendering support

## Code Completion & Editing

### Completion
- **hrsh7th/nvim-cmp** - Main completion engine
- **hrsh7th/cmp-emoji** - Emoji completion source
- **tzachar/cmp-tabnine** - TabNine AI code completion (currently disabled)
- **L3MON4D3/LuaSnip** - Snippet engine

### Comments
- **nvim-mini/mini.comment** - Smart commenting with context-aware comment strings
- **JoosepAlviste/nvim-ts-context-commentstring** - Context-aware comment strings for TypeScript

### Surround
- **kylechui/nvim-surround** (via LazyVim) - Surround text with brackets, quotes, etc.

## Git Integration

### Git Tools
- **lewis6991/gitsigns.nvim** - Git signs in the gutter showing:
  - Added, changed, deleted lines
  - Staged changes
  - Line blame information
- **f-person/git-blame.nvim** - Git blame information

## UI & Appearance

### Statusline
- **nvim-lualine/lualine.nvim** - Custom statusline with bubbles theme showing:
  - Mode indicator
  - Filename and branch
  - File format
  - File type and progress
  - Cursor location

### Colorschemes
- **folke/tokyonight.nvim** - Main colorscheme (transparent mode)
- **ellisonleao/gruvbox.nvim** - Gruvbox colorscheme
- **catppuccin/nvim** - Catppuccin colorscheme
- **scottmckendry/cyberdream.nvim** - Cyberdream colorscheme

### Color Highlighting
- **NvChad/nvim-colorizer.lua** - Highlight color codes (hex, rgb, etc.) in their actual colors

### Animations
- **nvim-mini/mini.animate** - Smooth animations for UI transitions
- **LazyVim extras: ui.mini-animate** - Animation extras

### Window Management
- **folke/edgy.nvim** - Window layout manager (currently disabled)
- **dstein64/nvim-scrollview** - Scrollbar indicator

### Minimap
- **nvim-mini/mini.map** - Code minimap showing file overview

## File Management & Navigation

### File Explorer
- **neo-tree** (via LazyVim) - File tree explorer

### Fuzzy Finder
- **nvim-telescope/telescope.nvim** - Powerful fuzzy finder for:
  - Files
  - Buffers
  - Grep/search
  - Many other sources

## LSP & Diagnostics

### Language Server Protocol
- **neovim/nvim-lspconfig** - LSP configuration for:
  - pyright (Python)
  - clangd (C/C++)
  - tsserver (TypeScript/JavaScript)

### Diagnostics
- **folke/trouble.nvim** - Beautiful diagnostics list with diagnostic signs

### Symbols
- **simrat39/symbols-outline.nvim** - Code symbols outline tree

## Treesitter

### Syntax Highlighting
- **nvim-treesitter/nvim-treesitter** - Advanced syntax highlighting with parsers for:
  - bash, go, html, javascript, json, lua
  - markdown, markdown_inline, python
  - query, regex, tsx, typescript, vim, yaml

## Tools & Utilities

### Snacks (Utility Collection)
- **folke/snacks.nvim** - Comprehensive utility plugin providing:
  - Big file handling
  - Notification system
  - Quick file navigation
  - Status column enhancements
  - Word navigation (jump to references)
  - Git integration (lazygit, blame, browse)
  - File renaming
  - Terminal integration
  - Various toggles (spell, wrap, line numbers, etc.)

### Mason (Package Manager)
- **mason-org/mason.nvim** - LSP, DAP, linters, and formatters installer
  - Ensures: stylua, shellcheck, shfmt, clangd

### Formatting
- **LazyVim extras: formatting.prettier** - Prettier formatter integration

## Specialized Tools

### LeetCode
- **kawre/leetcode.nvim** - LeetCode problem solving directly in Neovim
  - Configured for C++ with standard library includes
  - Test case management
  - Code execution and submission

### Obsidian
- **epwalsh/obsidian.nvim** - Obsidian note-taking integration
  - Workspaces: personal and work vaults

### Image Support
- **3rd/image.nvim** - Image rendering in Neovim (currently disabled)
- **vhyrro/luarocks.nvim** - LuaRocks integration for image.nvim (currently disabled)
- **HakonHarnes/img-clip.nvim** - Image pasting support (via avante)

## Dependencies & Core Libraries

### Core Libraries
- **nvim-lua/plenary.nvim** - Lua utility functions (used by many plugins)
- **MunifTanjim/nui.nvim** - UI component library
- **stevearc/dressing.nvim** - Better vim.ui.select and vim.ui.input
- **nvim-tree/nvim-web-devicons** - File type icons
- **rcarriga/nvim-notify** - Notification system (used by leetcode)
- **MeanderingProgrammer/render-markdown.nvim** - Markdown rendering (used by avante)

## Disabled Plugins

These plugins are configured but currently disabled (return {} early):

1. **p00f/clangd_extensions.nvim** - Clangd extensions
2. **folke/edgy.nvim** - Window layout manager
3. **3rd/image.nvim** - Image rendering
4. **vhyrro/luarocks.nvim** - LuaRocks
5. **tzachar/cmp-tabnine** - TabNine completion

## LazyVim Default Plugins

LazyVim includes many default plugins. Key ones include:
- **nvim-surround** - Text surrounding
- **neo-tree** - File explorer
- **which-key** - Key binding helper
- **nvim-notify** - Notifications
- **noice.nvim** - UI improvements
- **nvim-web-devicons** - Icons
- And many more core editing plugins

## Plugin Count Summary

- **Active Custom Plugins**: ~25
- **LazyVim Core Plugins**: ~50+ (included in framework)
- **Disabled Plugins**: 5
- **Total Configured**: ~80+ plugins

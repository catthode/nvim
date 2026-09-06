# Catthode for Neovim

> **From CRT to OLED.** Bringing warmth back to a world of cold themes. [cattho.de](https://cattho.de/)

A high-contrast Neovim colorscheme with true OLED black, warm tungsten highlights, Treesitter captures, LSP diagnostics, terminal colors, and common plugin integrations.

## Installation

### Neovim 0.12+

```lua
vim.pack.add({ { src = "https://github.com/catthode/nvim" } })
vim.cmd.colorscheme("catthode")
```

### lazy.nvim

```lua
{
  "catthode/nvim",
  name = "catthode",
  priority = 1000,
  lazy = false,
  config = function()
    require("catthode").setup()
    vim.cmd.colorscheme("catthode")
  end,
}
```

### Manual clone

```bash
git clone https://github.com/catthode/nvim \
  "${XDG_DATA_HOME:-$HOME/.local/share}/nvim/site/pack/catthode/start/catthode"
```

Then add `vim.cmd.colorscheme("catthode")` to `init.lua`.

## Configuration

Call `setup` before loading the colorscheme:

```lua
require("catthode").setup({
  transparent = false,
  terminal_colors = true,
  styles = {
    comments = { italic = true },
    keywords = { bold = true },
  },
})
vim.cmd.colorscheme("catthode")
```

## Palette

Catthode uses pure black (`#000000`), white phosphor text (`#ffffff`), amber focus (`#ff9e3b`), gold keywords (`#ffb86c`), and restrained warm/cool accents for syntax and diagnostics.

## License

MIT

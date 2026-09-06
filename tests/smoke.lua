local root = vim.fn.getcwd()
vim.opt.runtimepath:prepend(root)

require("catthode").setup({
  transparent = false,
  terminal_colors = true,
})
vim.cmd.colorscheme("catthode")

assert(vim.g.colors_name == "catthode", "colorscheme did not load")

local function color(group, field)
  local highlight = vim.api.nvim_get_hl(0, { name = group, link = false })
  return highlight[field]
end

assert(color("Normal", "bg") == 0x000000, "Normal background is not OLED black")
assert(color("Normal", "fg") == 0xffffff, "Normal foreground is not phosphor white")
assert(color("Function", "fg") == 0xff9e3b, "Function color is not Catthode amber")
assert(color("String", "fg") == 0xb9d665, "String color is not Catthode green")
assert(vim.g.terminal_color_3 == "#ffb86c", "terminal palette was not applied")

require("catthode").setup({ transparent = true })
require("catthode").load()
assert(color("Normal", "bg") == nil, "transparent background was not applied")

print("Catthode Neovim smoke test passed")

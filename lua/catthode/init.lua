local M = {}

M.config = {
  transparent = false,
  terminal_colors = true,
  styles = {
    comments = { italic = true },
    keywords = { bold = true },
  },
}

local function merge(base, overrides)
  return vim.tbl_deep_extend("force", base, overrides or {})
end

function M.setup(options)
  M.config = merge(M.config, options)
end

function M.load()
  if vim.g.colors_name then
    vim.cmd("highlight clear")
  end
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.o.termguicolors = true
  vim.g.colors_name = "catthode"

  local c = require("catthode.palette")
  local bg = M.config.transparent and "NONE" or c.base
  local sidebar = M.config.transparent and "NONE" or c.sidebar
  local set = vim.api.nvim_set_hl
  local groups = {
    Normal = { fg = c.text, bg = bg },
    NormalNC = { fg = c.variable, bg = bg },
    NormalFloat = { fg = c.text, bg = sidebar },
    FloatBorder = { fg = c.border, bg = sidebar },
    FloatTitle = { fg = c.gold, bg = sidebar, bold = true },
    ColorColumn = { bg = c.sidebar },
    Conceal = { fg = c.ignored },
    Cursor = { fg = c.base, bg = c.amber },
    CursorColumn = { bg = c.sidebar },
    CursorLine = { bg = c.sidebar },
    CursorLineNr = { fg = c.amber, bold = true },
    LineNr = { fg = c.ignored },
    Directory = { fg = c.blue },
    EndOfBuffer = { fg = c.base },
    ErrorMsg = { fg = c.red, bold = true },
    WinSeparator = { fg = c.border },
    Folded = { fg = c.comment, bg = c.sidebar },
    FoldColumn = { fg = c.border, bg = bg },
    SignColumn = { fg = c.comment, bg = bg },
    IncSearch = { fg = c.base, bg = c.amber, bold = true },
    CurSearch = { fg = c.base, bg = c.amber, bold = true },
    Search = { fg = c.base, bg = c.gold },
    MatchParen = { fg = c.wheat, bg = c.selection, bold = true },
    ModeMsg = { fg = c.gold, bold = true },
    MoreMsg = { fg = c.green },
    NonText = { fg = c.ignored },
    Pmenu = { fg = c.text, bg = c.sidebar },
    PmenuSel = { fg = c.base, bg = c.amber, bold = true },
    PmenuSbar = { bg = c.selection },
    PmenuThumb = { bg = c.border },
    Question = { fg = c.green },
    QuickFixLine = { bg = c.selection, bold = true },
    SpecialKey = { fg = c.ignored },
    SpellBad = { sp = c.red, undercurl = true },
    SpellCap = { sp = c.blue, undercurl = true },
    SpellLocal = { sp = c.cyan, undercurl = true },
    SpellRare = { sp = c.purple, undercurl = true },
    StatusLine = { fg = c.text, bg = c.selection },
    StatusLineNC = { fg = c.comment, bg = c.sidebar },
    TabLine = { fg = c.comment, bg = c.sidebar },
    TabLineFill = { bg = c.base },
    TabLineSel = { fg = c.base, bg = c.amber, bold = true },
    Title = { fg = c.wheat, bold = true },
    Visual = { bg = c.selection },
    WarningMsg = { fg = c.gold },
    Whitespace = { fg = c.selection },
    WildMenu = { fg = c.base, bg = c.gold },

    Comment = merge({ fg = c.comment }, M.config.styles.comments),
    Constant = { fg = c.purple },
    String = { fg = c.green },
    Character = { fg = c.green },
    Number = { fg = c.clay },
    Boolean = { fg = c.purple, bold = true },
    Float = { fg = c.clay },
    Identifier = { fg = c.variable },
    Function = { fg = c.amber },
    Statement = { fg = c.gold },
    Conditional = merge({ fg = c.gold }, M.config.styles.keywords),
    Repeat = merge({ fg = c.gold }, M.config.styles.keywords),
    Label = { fg = c.cyan },
    Operator = { fg = c.clay },
    Keyword = merge({ fg = c.gold }, M.config.styles.keywords),
    Exception = { fg = c.red },
    PreProc = { fg = c.tan },
    Include = { fg = c.gold },
    Define = { fg = c.tan },
    Macro = { fg = c.tan },
    PreCondit = { fg = c.tan },
    Type = { fg = c.wheat },
    StorageClass = { fg = c.gold },
    Structure = { fg = c.wheat },
    Typedef = { fg = c.wheat },
    Special = { fg = c.cyan },
    SpecialChar = { fg = c.cyan },
    Tag = { fg = c.gold },
    Delimiter = { fg = c.comment },
    SpecialComment = { fg = c.tan, italic = true },
    Debug = { fg = c.red },
    Underlined = { fg = c.blue, underline = true },
    Ignore = { fg = c.ignored },
    Error = { fg = c.red },
    Todo = { fg = c.base, bg = c.gold, bold = true },

    DiffAdd = { fg = c.green, bg = "#18200f" },
    DiffChange = { fg = c.gold, bg = "#241a0e" },
    DiffDelete = { fg = c.red, bg = "#260f0f" },
    DiffText = { fg = c.wheat, bg = c.selection, bold = true },
    DiagnosticError = { fg = c.red },
    DiagnosticWarn = { fg = c.gold },
    DiagnosticInfo = { fg = c.blue },
    DiagnosticHint = { fg = c.cyan },
    DiagnosticOk = { fg = c.green },
    DiagnosticUnderlineError = { sp = c.red, undercurl = true },
    DiagnosticUnderlineWarn = { sp = c.gold, undercurl = true },
    DiagnosticUnderlineInfo = { sp = c.blue, undercurl = true },
    DiagnosticUnderlineHint = { sp = c.cyan, undercurl = true },

    ["@variable"] = { fg = c.variable },
    ["@variable.builtin"] = { fg = c.red, italic = true },
    ["@variable.parameter"] = { fg = c.tan },
    ["@variable.member"] = { fg = c.blue },
    ["@constant"] = { fg = c.purple },
    ["@constant.builtin"] = { fg = c.purple, bold = true },
    ["@module"] = { fg = c.tan },
    ["@string"] = { fg = c.green },
    ["@string.escape"] = { fg = c.cyan },
    ["@string.regexp"] = { fg = c.cyan },
    ["@character"] = { fg = c.green },
    ["@number"] = { fg = c.clay },
    ["@boolean"] = { fg = c.purple, bold = true },
    ["@function"] = { fg = c.amber },
    ["@function.builtin"] = { fg = c.amber, italic = true },
    ["@function.method"] = { fg = c.amber },
    ["@constructor"] = { fg = c.wheat },
    ["@keyword"] = merge({ fg = c.gold }, M.config.styles.keywords),
    ["@keyword.return"] = { fg = c.gold, bold = true },
    ["@keyword.exception"] = { fg = c.red },
    ["@operator"] = { fg = c.clay },
    ["@type"] = { fg = c.wheat },
    ["@type.builtin"] = { fg = c.wheat, italic = true },
    ["@property"] = { fg = c.blue },
    ["@attribute"] = { fg = c.tan },
    ["@punctuation.delimiter"] = { fg = c.comment },
    ["@punctuation.bracket"] = { fg = c.text },
    ["@punctuation.special"] = { fg = c.cyan },
    ["@comment"] = merge({ fg = c.comment }, M.config.styles.comments),
    ["@markup.heading"] = { fg = c.wheat, bold = true },
    ["@markup.link"] = { fg = c.blue, underline = true },
    ["@markup.raw"] = { fg = c.green },

    LspReferenceText = { bg = c.selection },
    LspReferenceRead = { bg = c.selection },
    LspReferenceWrite = { bg = c.selection, underline = true },
    GitSignsAdd = { fg = c.green },
    GitSignsChange = { fg = c.gold },
    GitSignsDelete = { fg = c.red },
    TelescopeBorder = { fg = c.border },
    TelescopePromptBorder = { fg = c.amber },
    TelescopeSelection = { bg = c.selection, bold = true },
    NvimTreeFolderIcon = { fg = c.gold },
    NvimTreeGitDirty = { fg = c.clay },
    NvimTreeGitNew = { fg = c.green },
    WhichKey = { fg = c.amber },
    WhichKeyGroup = { fg = c.gold },
    WhichKeyDesc = { fg = c.text },
  }

  for group, opts in pairs(groups) do
    set(0, group, opts)
  end

  if M.config.terminal_colors then
    local terminal = {
      c.sidebar, c.red, c.green, c.gold, c.blue, c.purple, c.cyan, c.comment,
      c.border, c.red, c.green, c.wheat, c.blue, c.purple, c.cyan, c.text,
    }
    for index, color in ipairs(terminal) do
      vim.g["terminal_color_" .. (index - 1)] = color
    end
  end
end

return M

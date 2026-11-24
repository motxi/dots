vim.g.mapleader = " "
vim.g.maplocalleader = " "

local o = vim.opt

o.number = true
o.relativenumber = true
o.termguicolors = true
o.cursorline = true
o.wrap = true
o.scrolloff = 8
o.signcolumn = "yes"

o.mouse = "a"
o.clipboard = "unnamedplus"
o.timeoutlen = 500
o.updatetime = 250

o.ignorecase = true
o.smartcase = true
o.hlsearch = true
o.incsearch = true

o.splitright = true
o.splitbelow = true

o.undofile = true
o.swapfile = false

o.smartindent = true
o.expandtab = true
o.shiftwidth = 4
o.tabstop = 4
o.softtabstop = 4

o.list = true

o.listchars = {
  tab = "» ",
  trail = "·",
}

o.fillchars = {
    eob = " "
}


-- Charcoal palette (same hexes as kitty/rofi/yazi/fzf). Syntax mirrors what
-- the 16-color kitty palette gives; diffs use the same green/red as git.
local c = {
    bg = "#141414", bg_alt = "#1c1c1c", surface = "#262626", inactive = "#303030",
    focus = "#3d3d3d", dim = "#5e5e5e", fg_dim = "#8c8c8c", fg = "#d0d0d0",
    accent = "#e0c341", red = "#c07070", green = "#7f9a65",
    light = "#a8a8a8", teal = "#94a8a8",
}

for group, spec in pairs({
    Normal = { fg = c.fg, bg = c.bg },
    NormalFloat = { fg = c.fg, bg = c.bg_alt },
    FloatBorder = { fg = c.focus, bg = c.bg_alt },
    CursorLine = { bg = c.bg_alt },
    CursorLineNr = { fg = c.accent, bold = true },
    LineNr = { fg = c.dim },
    ColorColumn = { bg = c.bg_alt },
    Visual = { bg = c.focus },
    Search = { fg = c.bg, bg = c.accent },
    CurSearch = { fg = c.bg, bg = c.accent, bold = true },
    IncSearch = { fg = c.bg, bg = c.accent, bold = true },
    MatchParen = { fg = c.accent, bold = true },
    StatusLine = { fg = c.fg, bg = c.surface },
    StatusLineNC = { fg = c.dim, bg = c.bg_alt },
    WinSeparator = { fg = c.inactive },
    Pmenu = { fg = c.fg_dim, bg = c.surface },
    PmenuSel = { fg = c.fg, bg = c.focus },
    PmenuThumb = { bg = c.dim },
    NonText = { fg = c.dim },
    Whitespace = { fg = c.dim },
    Folded = { fg = c.fg_dim, bg = c.bg_alt },
    CursorColumn = { bg = c.bg_alt },
    SignColumn = { fg = c.dim },
    Conceal = { fg = c.dim },
    QuickFixLine = { fg = c.teal },
    WinBar = { fg = c.fg_dim, bg = c.bg, bold = true },
    WinBarNC = { fg = c.dim, bg = c.bg },
    Todo = { fg = c.accent, bold = true },

    Comment = { fg = c.dim },
    String = { fg = c.light },
    Identifier = { fg = c.fg_dim },
    Function = { fg = c.teal },
    Special = { fg = c.teal },
    Directory = { fg = c.teal },
    Statement = { fg = c.fg, bold = true },
    Constant = { fg = c.fg },
    Type = { fg = c.fg },
    PreProc = { fg = c.fg },
    Operator = { fg = c.fg },
    Delimiter = { fg = c.fg },
    ["@variable"] = { fg = c.fg },
    Title = { fg = c.fg, bold = true },

    ErrorMsg = { fg = c.red },
    WarningMsg = { fg = c.accent },
    MoreMsg = { fg = c.teal },
    Question = { fg = c.teal },
    ModeMsg = { fg = c.fg_dim },
    OkMsg = { fg = c.green },
    Error = { fg = c.bg, bg = c.red },
    DiagnosticError = { fg = c.red },
    DiagnosticWarn = { fg = c.accent },
    DiagnosticInfo = { fg = c.teal },
    DiagnosticHint = { fg = c.fg_dim },
    DiagnosticOk = { fg = c.green },

    Added = { fg = c.green },
    Removed = { fg = c.red },
    Changed = { fg = c.accent },
    DiffAdd = { bg = "#292f24" },
    DiffDelete = { fg = c.red, bg = "#352424" },
    DiffChange = { bg = c.surface },
    DiffText = { bg = "#3d371d" },
}) do
    vim.api.nvim_set_hl(0, group, spec)
end

local M = {}

function M.setup(p)
  local highlights = {
    -- Base (from estilo base.yml)
    ColorColumn = { bg = p.shadow },
    CursorColumn = { bg = p.shadow },
    CursorLine = { bg = p.shadow },
    CursorLineNr = { fg = p.blue2 },
    Directory = { fg = p.blue1 },
    DiffAdd = { bg = p.green5 },
    DiffChange = { bg = p.blue5 },
    DiffDelete = { fg = p.red1, bg = p.red3 },
    DiffText = { bg = p.blue5, underline = true },
    Conceal = { fg = p.conceal },
    ErrorMsg = { fg = p.red1, reverse = true },
    VertSplit = { fg = p.bg, bg = p.bg },
    WinSeparator = { fg = p.bg, bg = p.bg },
    Folded = { fg = p.grey2, bg = p.dark },
    FoldColumn = { fg = p.grey2, bg = p.dark },
    SignColumn = { fg = p.grey1, bg = p.bg },
    IncSearch = { fg = p.highlighted, bg = p.darkest, bold = true, reverse = true },
    LineNr = { fg = p.grey3 },
    MatchParen = { fg = p.red1, bold = true },
    NonText = { fg = p.grey3 },
    Normal = { fg = p.text, bg = p.bg },
    Pmenu = { fg = p.pearl, bg = p.menu },
    PmenuSel = { bg = p.menu_sel, bold = true },
    PmenuMatch = { fg = p.blue2, bold = true },
    PmenuSbar = { fg = p.blue4, bg = p.blue4 },
    PmenuThumb = { fg = p.green1, bg = p.green1 },
    Question = { fg = p.green1 },
    Search = { fg = p.darkest, bg = p.match },
    SpecialKey = { fg = p.grey3 },
    SpellBad = { fg = p.red1 },
    SpellLocal = { fg = p.yellow1 },
    SpellCap = { fg = p.yellow2 },
    SpellRare = { fg = p.blue2 },
    StatusLine = { fg = p.darker, bg = p.grey2, bold = true },
    StatusLineNC = { fg = p.grey1, bg = p.grey3 },
    TabLine = { fg = p.grey1, bg = p.grey3 },
    TabLineFill = { bg = p.grey3 },
    TabLineSel = { fg = p.green1, bold = true },
    Title = { fg = p.blue1, bold = true },
    Visual = { bg = p.blue5, bold = true },
    VisualNOS = { bg = p.blue5, bold = true },
    WarningMsg = { link = "DiagnosticWarn" },
    WildMenu = { fg = p.bg, bg = p.green1, bold = true },
    Comment = { fg = p.grey2 },
    Constant = { fg = p.yellow2 },
    String = { fg = p.yellow1 },
    Character = { fg = p.yellow2 },
    Boolean = { fg = p.yellow2 },
    Number = { fg = p.yellow2 },
    Float = { fg = p.yellow2 },
    Identifier = { fg = p.pearl },
    Function = { fg = p.blue1 },
    Statement = { fg = p.blue2 },
    Conditional = { fg = p.green1 },
    Operator = { fg = p.red1 },
    Exception = { fg = p.red1 },
    PreProc = { fg = p.green1 },
    Type = { fg = p.blue2 },
    Special = { fg = p.blue2 },
    Underlined = { underline = true },
    Error = { fg = p.text, bg = p.red1 },
    Todo = { fg = p.red1, bold = true },

    -- which-key.nvim
    WhichKeyNormal = { fg = p.text, bg = p.panel },
    WhichKeyBorder = { fg = p.bg, bg = p.bg },
    WhichKeyTitle = { fg = p.blue1, bg = p.bg, bold = true },
    WhichKeyGroup = { link = "Keyword" },
    WhichKeyDesc = { link = "Identifier" },
    WhichKeySeparator = { link = "Comment" },
    WhichKey = { link = "Function" },

    -- Floating windows (LSP hover, diagnostics, ui2 messages): the which-key
    -- panel. Without these, `hi clear` leaves Neovim's near-black default.
    NormalFloat = { fg = p.text, bg = p.panel },
    FloatBorder = { fg = p.grey2, bg = p.panel },
    FloatTitle = { fg = p.blue1, bg = p.panel, bold = true },

    -- blink.cmp, in the style of which-key: light text, blue accents
    BlinkCmpLabelMatch = { link = "PmenuMatch" },
    BlinkCmpKind = { fg = p.blue2 },
    BlinkCmpMenuBorder = { fg = p.grey2, bg = p.menu },
    BlinkCmpDocBorder = { fg = p.grey2, bg = p.panel },

    -- mini.starter
    MiniStarterItemPrefix = { fg = p.gold, bold = true },

    -- Treesitter (from estilo treesitter.yml - only non-empty overrides)
    ["@function"] = { fg = p.green1 },
    ["@keyword"] = { fg = p.blue2 },
    ["@keyword.import.typescript"] = { link = "@keyword" },
    ["@keyword.type.typescript"] = { link = "@function" },
    -- ["@punctuation.delimiter.typescript"] = { fg = p.red1 },

    -- LSP (from estilo lsp.yml)
    ["@lsp.type.function.typescript"] = { fg = p.green1 },

    -- Diff (from estilo diff.yml - non-empty)
    diffRemoved = { fg = p.red1 },
    diffChanged = { fg = p.blue1 },
    diffAdded = { fg = p.green1 },
    diffSubname = { fg = p.green2 },

    -- Git (from estilo vim-gitgutter.yml)
    GitGutterAdd = { fg = p.green1 },
    GitGutterChange = { fg = p.blue1 },
    GitGutterDelete = { fg = p.red1 },
    GitGutterChangeDelete = { fg = p.red1 },

    -- Markdown (from estilo markdown.yml - non-empty)
    markdownH1 = { fg = p.blue1, bold = true },
    markdownHeadingRule = { fg = p.red1, bold = true },
    markdownHeadingDelimiter = { fg = p.red1, bold = true },
    markdownListMarker = { fg = p.yellow2 },
    markdownBlockquote = { fg = p.yellow2 },
    markdownRule = { fg = p.green1 },
    markdownLinkText = { fg = p.green1 },
    markdownLinkTextDelimiter = { fg = p.blue1 },
    markdownLinkDelimiter = { fg = p.blue1 },
    markdownIdDeclaration = { fg = p.green2 },
    markdownAutomaticLink = { fg = p.blue2 },
    markdownUrl = { fg = p.blue2 },
    markdownUrlTitle = { fg = p.yellow1 },
    markdownUrlDelimiter = { fg = p.yellow2 },
    markdownUrlTitleDelimiter = { fg = p.yellow3 },
    markdownCodeDelimiter = { fg = p.blue2 },
    markdownCode = { fg = p.yellow1 },
    markdownEscape = { fg = p.blue2 },
    markdownError = { fg = p.red1 },
  }

  -- Diagnostics
  for severity, fg in pairs({ Error = p.error, Warn = p.warn, Info = p.info, Hint = p.hint }) do
    for _, kind in ipairs({ "", "VirtualText", "Sign", "Floating" }) do
      highlights["Diagnostic" .. kind .. severity] = { fg = fg }
    end
    highlights["DiagnosticUnderline" .. severity] = { underline = true, sp = fg }
  end

  return highlights
end

return M

-- Polaris
-- The identity of the pocket-* apps: Ice on Void, here in its brighter "Flash" variant.
-- `:set background=dark` gives Void, `:set background=light` gives Daylight.
--
-- Every color is a token of @smotastic/pocket-design (0.10.0). Values marked `new` are trial values
-- that the kit does not have yet; once they are tuned here, they move into the kit and this file is
-- generated from its tokens.

local palettes = {
  -- Void: the blue-black ground, with an electric Ice as the signal.
  dark = {
    bg = '#070b14', -- void.950, the deepest ground
    panel = '#0d1422', -- void.900
    float = '#111a2b', -- void.875
    cursorline = '#0d1422', -- void.900
    line = '#16203a', -- void.800
    border = '#2a3a5c', -- void.700
    selection = '#0f2333', -- ice.900

    fg = '#d7e3f4', -- void.100
    fg_soft = '#a6b3c6', -- void.300 (new)
    muted = '#8190a6', -- void.400
    faint = '#5a6d8f', -- void.600
    nontext = '#2a3a5c', -- void.700

    signal = '#4fd8ff', -- ice.400 (new), the electric Ice
    ice = '#a8e8ff', -- ice.200
    search = '#a8e8ff', -- ice.200
    teal = '#5fd8c4', -- lagoon.300
    blue = '#9eb3f5', -- periwinkle.300
    mint = '#6ee7b0', -- ansi.10
    amber = '#f5a742', -- amber.400 (new)

    green = '#3ddc84', -- green.300
    yellow = '#ffc233', -- yellow.300
    red = '#ff5a5f', -- red.300
    green_soft = '#04140b', -- green.950
    yellow_soft = '#261c06', -- yellow.950
    red_soft = '#2a1016', -- red.950
    info_soft = '#0f2333', -- ice.900

    -- Text on a filled signal, search or mode.
    ink = '#070b14', -- void.950

    -- color.ansi.*
    terminal = {
      '#1c2333', '#f87171', '#3ecf8e', '#e8dd7a', '#7c9cff', '#d38bf0', '#5fd3e0', '#c9d3e0',
      '#5a6d8f', '#ff9a9a', '#6ee7b0', '#f5ee9e', '#a8e8ff', '#e5b3f8', '#8ee6f0', '#ffffff',
    },
  },

  -- Daylight: the cool light ground, with a deep Ice as the signal.
  light = {
    bg = '#eef2f7', -- daylight.100, the deepest ground
    panel = '#e2e8f0', -- daylight.150
    float = '#ffffff', -- daylight.50
    cursorline = '#e2e8f0', -- daylight.150
    line = '#d6dde8', -- daylight.200
    border = '#b3bfd0', -- daylight.300
    selection = '#dcecf2', -- ice.100

    fg = '#0b1220', -- daylight.950
    fg_soft = '#4f5b6e', -- daylight.700
    muted = '#4f5b6e', -- daylight.700
    faint = '#7d8ba0', -- daylight.500
    nontext = '#b3bfd0', -- daylight.300

    signal = '#08739a', -- ice.650 (new), the deep electric Ice
    ice = '#1d4357', -- ice.800
    search = '#9cc6d6', -- ice.300
    teal = '#0d6f62', -- lagoon.700
    blue = '#3b56b0', -- periwinkle.700
    mint = '#0d6b3d', -- green.700
    amber = '#7f5a0a', -- amber.700

    green = '#0d6b3d', -- green.700
    yellow = '#7f5200', -- yellow.700
    red = '#c4142b', -- red.700
    green_soft = '#e1f2e8', -- green.100
    yellow_soft = '#fbf0d9', -- yellow.100
    red_soft = '#fbe4e6', -- red.100
    info_soft = '#dcecf2', -- ice.100

    ink = '#ffffff', -- daylight.50

    -- Polaris has no light ANSI palette yet (new): the deep hues stand in.
    terminal = {
      '#0b1220', '#c4142b', '#0d6b3d', '#7f5200', '#3b56b0', '#5b47c2', '#0d6f62', '#4f5b6e',
      '#7d8ba0', '#a3442b', '#2a6e3c', '#7f5a0a', '#1f6f8b', '#a3386a', '#08739a', '#b3bfd0',
    },
  },
}

local background = vim.o.background == 'light' and 'light' or 'dark'
local p = palettes[background]

local function set(name, value)
  vim.api.nvim_set_hl(0, name, value)
end

vim.cmd.highlight('clear')
if vim.fn.exists('syntax_on') == 1 then vim.cmd.syntax('reset') end

vim.o.termguicolors = true
vim.g.colors_name = 'polaris'

-- Core editor UI.
set('Normal', { fg = p.fg, bg = p.bg })
set('NormalNC', { link = 'Normal' })
-- Floats show their edge with an outline, as the apps' panels do.
set('NormalFloat', { fg = p.fg, bg = p.float })
set('FloatBorder', { fg = p.border, bg = p.float })
set('FloatTitle', { fg = p.signal, bg = p.float, bold = true })
set('SignColumn', { fg = p.faint, bg = p.bg })
set('EndOfBuffer', { fg = p.bg, bg = p.bg })
set('Cursor', { fg = p.ink, bg = p.signal })
set('lCursor', { link = 'Cursor' })
set('CursorIM', { link = 'Cursor' })
set('TermCursor', { link = 'Cursor' })
set('CursorLine', { bg = p.cursorline })
set('CursorColumn', { link = 'CursorLine' })
set('CursorLineNr', { fg = p.signal, bold = true })
set('LineNr', { fg = p.faint })
set('FoldColumn', { fg = p.faint, bg = p.bg })
set('Folded', { fg = p.muted, bg = p.panel })
set('ColorColumn', { bg = p.panel })
set('WinSeparator', { fg = p.line, bg = p.bg })
set('VertSplit', { link = 'WinSeparator' })
set('Visual', { bg = p.selection })
set('VisualNOS', { link = 'Visual' })
set('Search', { fg = p.ink, bg = p.search })
set('CurSearch', { fg = p.ink, bg = p.signal, bold = true })
set('IncSearch', { link = 'CurSearch' })
set('Substitute', { fg = p.ink, bg = p.amber, bold = true })
set('MatchParen', { fg = p.signal, bold = true, underline = true })
set('Conceal', { fg = p.muted })
set('NonText', { fg = p.nontext })
set('Whitespace', { link = 'NonText' })
set('SpecialKey', { link = 'NonText' })
set('Directory', { fg = p.teal })
set('Title', { fg = p.signal, bold = true })
set('Question', { fg = p.signal })
set('MoreMsg', { fg = p.signal })
set('ModeMsg', { fg = p.fg, bold = true })
set('WarningMsg', { fg = p.yellow })
set('ErrorMsg', { fg = p.red, bold = true })
set('WildMenu', { fg = p.ink, bg = p.signal })
set('QuickFixLine', { bg = p.selection })

-- Menus and command-line completion.
set('Pmenu', { fg = p.fg, bg = p.float })
set('PmenuSel', { fg = p.fg, bg = p.selection, bold = true })
set('PmenuSbar', { bg = p.float })
set('PmenuThumb', { bg = p.border })
set('PmenuMatch', { fg = p.signal, bold = true })
set('PmenuMatchSel', { fg = p.signal, bg = p.selection, bold = true })
set('PmenuKind', { fg = p.ice, bg = p.float })
set('PmenuKindSel', { fg = p.ice, bg = p.selection })
set('PmenuExtra', { fg = p.muted, bg = p.float })
set('PmenuExtraSel', { fg = p.fg_soft, bg = p.selection })

-- Status line and tab line.
set('StatusLine', { fg = p.fg, bg = p.panel })
set('StatusLineNC', { fg = p.muted, bg = p.panel })
set('WinBar', { fg = p.fg_soft, bg = p.bg, bold = true })
set('WinBarNC', { fg = p.muted, bg = p.bg })
set('TabLine', { fg = p.muted, bg = p.panel })
set('TabLineFill', { bg = p.bg })
set('TabLineSel', { fg = p.signal, bg = p.bg, bold = true })

-- Diagnostics and version control.
set('DiagnosticError', { fg = p.red })
set('DiagnosticWarn', { fg = p.yellow })
set('DiagnosticInfo', { fg = p.ice })
set('DiagnosticHint', { fg = p.teal })
set('DiagnosticOk', { fg = p.green })
set('DiagnosticUnderlineError', { sp = p.red, undercurl = true })
set('DiagnosticUnderlineWarn', { sp = p.yellow, undercurl = true })
set('DiagnosticUnderlineInfo', { sp = p.ice, undercurl = true })
set('DiagnosticUnderlineHint', { sp = p.teal, undercurl = true })
set('DiagnosticVirtualTextError', { fg = p.red, bg = p.red_soft })
set('DiagnosticVirtualTextWarn', { fg = p.yellow, bg = p.yellow_soft })
set('DiagnosticVirtualTextInfo', { fg = p.ice, bg = p.info_soft })
set('DiagnosticVirtualTextHint', { fg = p.teal, bg = p.info_soft })
set('DiagnosticUnnecessary', { fg = p.faint })
set('LspReferenceText', { bg = p.selection })
set('LspReferenceRead', { link = 'LspReferenceText' })
set('LspReferenceWrite', { bg = p.selection, underline = true })
set('LspInlayHint', { fg = p.faint, italic = true })
set('LspSignatureActiveParameter', { fg = p.signal, bold = true })
set('DiffAdd', { bg = p.green_soft })
set('DiffChange', { bg = p.yellow_soft })
set('DiffDelete', { fg = p.red, bg = p.red_soft })
set('DiffText', { fg = p.yellow, bg = p.yellow_soft, bold = true })
set('Added', { fg = p.green })
set('Changed', { fg = p.yellow })
set('Removed', { fg = p.red })
set('GitSignsAdd', { fg = p.green })
set('GitSignsChange', { fg = p.yellow })
set('GitSignsDelete', { fg = p.red })

-- Built-in syntax groups. The electric Ice marks keywords, the pale Ice functions; types are
-- periwinkle, strings mint, and amber is the one warm accent for constants.
set('Comment', { fg = p.muted, italic = true })
set('Constant', { fg = p.amber })
set('String', { fg = p.mint })
set('Character', { link = 'String' })
set('Number', { fg = p.amber })
set('Boolean', { fg = p.amber })
set('Float', { link = 'Number' })
set('Identifier', { fg = p.fg })
set('Function', { fg = p.ice })
set('Statement', { fg = p.signal })
set('Conditional', { link = 'Statement' })
set('Repeat', { link = 'Statement' })
set('Label', { fg = p.teal })
set('Operator', { fg = p.fg_soft })
set('Keyword', { fg = p.signal })
set('Exception', { link = 'Keyword' })
set('PreProc', { fg = p.signal })
set('Include', { link = 'PreProc' })
set('Define', { link = 'PreProc' })
set('Macro', { fg = p.teal })
set('Type', { fg = p.blue })
set('StorageClass', { link = 'Keyword' })
set('Structure', { link = 'Type' })
set('Typedef', { link = 'Type' })
set('Special', { fg = p.teal })
set('SpecialChar', { fg = p.teal })
set('Tag', { fg = p.signal })
set('Delimiter', { fg = p.fg_soft })
set('SpecialComment', { fg = p.teal, italic = true })
set('Debug', { fg = p.red })
set('Underlined', { fg = p.blue, underline = true })
set('Error', { fg = p.red, undercurl = true })
set('Todo', { fg = p.ink, bg = p.signal, bold = true })

-- Treesitter captures. Treesitter is Neovim's syntax parser.
set('@comment', { link = 'Comment' })
set('@none', {})
set('@variable', { fg = p.fg })
set('@variable.builtin', { fg = p.amber })
set('@variable.parameter', { fg = p.fg, italic = true })
set('@variable.member', { fg = p.fg })
set('@constant', { link = 'Constant' })
set('@constant.builtin', { link = 'Constant' })
set('@module', { fg = p.blue })
set('@label', { link = 'Label' })
set('@string', { link = 'String' })
set('@string.escape', { fg = p.teal })
set('@string.regexp', { fg = p.teal })
set('@string.special', { fg = p.teal })
set('@character', { link = 'String' })
set('@number', { link = 'Number' })
set('@boolean', { link = 'Boolean' })
set('@function', { link = 'Function' })
set('@function.builtin', { fg = p.ice, italic = true })
set('@function.call', { link = 'Function' })
set('@function.method', { link = 'Function' })
set('@function.method.call', { link = 'Function' })
set('@constructor', { fg = p.blue })
set('@keyword', { link = 'Keyword' })
set('@keyword.function', { link = 'Keyword' })
set('@keyword.operator', { link = 'Keyword' })
set('@keyword.return', { link = 'Keyword' })
set('@operator', { link = 'Operator' })
set('@type', { link = 'Type' })
set('@type.builtin', { fg = p.blue, italic = true })
set('@type.definition', { link = 'Type' })
set('@property', { fg = p.fg })
set('@attribute', { fg = p.teal })
set('@punctuation.delimiter', { link = 'Delimiter' })
set('@punctuation.bracket', { link = 'Delimiter' })
set('@punctuation.special', { fg = p.teal })
set('@tag', { link = 'Tag' })
set('@tag.attribute', { fg = p.ice })
set('@tag.delimiter', { link = 'Delimiter' })
set('@markup.heading', { fg = p.signal, bold = true })
set('@markup.strong', { fg = p.fg, bold = true })
set('@markup.italic', { fg = p.fg, italic = true })
set('@markup.link', { fg = p.blue, underline = true })
set('@markup.link.url', { fg = p.blue, underline = true })
set('@markup.raw', { fg = p.mint })
set('@markup.list', { fg = p.signal })
set('@markup.quote', { fg = p.muted, italic = true })
set('@diff.plus', { fg = p.green })
set('@diff.minus', { fg = p.red })
set('@diff.delta', { fg = p.yellow })

-- LSP semantic tokens. These groups cover servers that provide semantic data.
set('@lsp.type.comment', { link = '@comment' })
set('@lsp.type.keyword', { link = '@keyword' })
set('@lsp.type.function', { link = '@function' })
set('@lsp.type.method', { link = '@function.method' })
set('@lsp.type.parameter', { link = '@variable.parameter' })
set('@lsp.type.variable', { link = '@variable' })
set('@lsp.type.property', { link = '@property' })
set('@lsp.type.type', { link = '@type' })
set('@lsp.type.class', { link = '@type' })
set('@lsp.type.interface', { link = '@type' })
set('@lsp.type.typeParameter', { link = '@type' })
set('@lsp.type.enum', { link = '@type' })
set('@lsp.type.enumMember', { link = '@constant' })
set('@lsp.type.namespace', { link = '@module' })
set('@lsp.type.decorator', { link = '@attribute' })
set('@lsp.type.string', { link = '@string' })
set('@lsp.type.number', { link = '@number' })
set('@lsp.type.operator', { link = '@operator' })
set('@lsp.mod.readonly', { link = '@constant' })
set('@lsp.typemod.variable.defaultLibrary', { link = '@variable.builtin' })

-- Telescope.
set('TelescopeNormal', { fg = p.fg, bg = p.float })
set('TelescopeBorder', { fg = p.border, bg = p.float })
set('TelescopePromptNormal', { fg = p.fg, bg = p.float })
set('TelescopePromptBorder', { fg = p.border, bg = p.float })
set('TelescopePromptPrefix', { fg = p.signal, bg = p.float })
set('TelescopePromptTitle', { fg = p.ink, bg = p.signal, bold = true })
set('TelescopePreviewTitle', { fg = p.ink, bg = p.mint, bold = true })
set('TelescopeResultsTitle', { fg = p.ink, bg = p.blue, bold = true })
set('TelescopeSelection', { fg = p.fg, bg = p.selection, bold = true })
set('TelescopeSelectionCaret', { fg = p.signal, bg = p.selection })
set('TelescopeMatching', { fg = p.signal, bold = true })
set('TelescopeMultiSelection', { fg = p.ice, bg = p.selection })
set('TelescopePreviewNormal', { fg = p.fg, bg = p.bg })
set('TelescopePreviewBorder', { fg = p.border, bg = p.bg })
set('TelescopePreviewMatch', { link = 'Search' })

-- Common navigation and completion plugins.
set('WhichKey', { fg = p.signal })
set('WhichKeyGroup', { fg = p.blue })
set('WhichKeyDesc', { fg = p.fg })
set('WhichKeySeparator', { fg = p.faint })
set('WhichKeyValue', { fg = p.muted })
set('NvimTreeNormal', { fg = p.fg, bg = p.panel })
set('NvimTreeNormalNC', { fg = p.fg_soft, bg = p.panel })
set('NvimTreeFolderName', { fg = p.teal })
set('NvimTreeOpenedFolderName', { fg = p.teal, bold = true })
set('NvimTreeRootFolder', { fg = p.signal, bold = true })
set('NvimTreeGitNew', { fg = p.green })
set('NvimTreeGitDirty', { fg = p.yellow })
set('NeoTreeNormal', { fg = p.fg, bg = p.panel })
set('NeoTreeNormalNC', { fg = p.fg_soft, bg = p.panel })
set('NeoTreeCursorLine', { bg = p.line, bold = true })
set('NeoTreeDirectoryName', { fg = p.teal })
set('NeoTreeDirectoryIcon', { fg = p.teal })
set('NeoTreeRootName', { fg = p.signal, bold = true })
set('NeoTreeGitAdded', { fg = p.green })
set('NeoTreeGitModified', { fg = p.yellow })
set('NeoTreeGitDeleted', { fg = p.red })
set('NeoTreeGitUntracked', { fg = p.mint })
set('NeoTreeWinSeparator', { fg = p.panel, bg = p.panel })
set('BlinkCmpMenu', { fg = p.fg, bg = p.float })
set('BlinkCmpMenuBorder', { fg = p.border, bg = p.float })
set('BlinkCmpMenuSelection', { fg = p.fg, bg = p.selection, bold = true })
set('BlinkCmpLabel', { fg = p.fg })
set('BlinkCmpLabelMatch', { fg = p.signal, bold = true })
set('BlinkCmpLabelDetail', { fg = p.muted })
set('BlinkCmpLabelDescription', { fg = p.muted })
set('BlinkCmpKind', { fg = p.ice })
set('BlinkCmpDoc', { fg = p.fg, bg = p.float })
set('BlinkCmpDocBorder', { fg = p.border, bg = p.float })
set('BlinkCmpSignatureHelp', { fg = p.fg, bg = p.float })
set('BlinkCmpSignatureHelpBorder', { fg = p.border, bg = p.float })

-- mini.nvim, todo-comments, and LSP progress.
set('MiniStatuslineModeNormal', { fg = p.ink, bg = p.signal, bold = true })
set('MiniStatuslineModeInsert', { fg = p.ink, bg = p.mint, bold = true })
set('MiniStatuslineModeVisual', { fg = p.ink, bg = p.blue, bold = true })
set('MiniStatuslineModeReplace', { fg = p.ink, bg = p.red, bold = true })
set('MiniStatuslineModeCommand', { fg = p.ink, bg = p.amber, bold = true })
set('MiniStatuslineModeOther', { fg = p.ink, bg = p.teal, bold = true })
set('MiniStatuslineDevinfo', { fg = p.fg_soft, bg = p.line })
set('MiniStatuslineFilename', { fg = p.fg, bg = p.panel })
set('MiniStatuslineFileinfo', { fg = p.fg_soft, bg = p.line })
set('MiniStatuslineInactive', { fg = p.muted, bg = p.panel })
set('TodoFgTODO', { fg = p.signal, bold = true })
set('TodoBgTODO', { fg = p.ink, bg = p.signal, bold = true })
set('TodoFgFIX', { fg = p.red, bold = true })
set('TodoBgFIX', { fg = p.ink, bg = p.red, bold = true })
set('TodoFgFIXME', { fg = p.red, bold = true })
set('TodoBgFIXME', { fg = p.ink, bg = p.red, bold = true })
set('TodoFgWARN', { fg = p.yellow, bold = true })
set('TodoBgWARN', { fg = p.ink, bg = p.yellow, bold = true })
set('TodoFgHACK', { fg = p.amber, bold = true })
set('TodoBgHACK', { fg = p.ink, bg = p.amber, bold = true })
set('TodoFgNOTE', { fg = p.mint, bold = true })
set('TodoBgNOTE', { fg = p.ink, bg = p.mint, bold = true })
set('FidgetTask', { fg = p.muted })
set('FidgetTitle', { fg = p.signal, bold = true })
set('FidgetGroup', { fg = p.blue })

-- Terminal ANSI colors. These also affect terminal buffers inside Neovim.
for i, color in ipairs(p.terminal) do
  vim.g['terminal_color_' .. (i - 1)] = color
end

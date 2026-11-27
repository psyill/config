---@class Color
---@field fg string?
---@field bg string?
---@field sp string?

---@type table<string, Color>
local palette = {
  blue_corn = { fg = "#1a5fff", bg = "#071840" },
  blue_pale = { fg = "#85b2fe", bg = "#1c3644" },
  blue_sky = { fg = "#0094ff", bg = "#002737" },
  black = { fg = "#000000" },
  cyan = { fg = "#3ef3ff", bg = "#00363f" },
  cyan_light = { fg = "#8fd4ff", bg = "#02162f" },
  cyan_spell = { sp = "#66cccc" },
  dark_blue = { bg = "#080008" },
  dark_green = { fg = "#00ff00" },
  dark_red = { bg = "#3c1616" },
  green = { fg = "#50f050", bg = "#104010" },
  green_lime = { fg = "#9ffd39", bg = "#33570f" },
  green_moss = { fg = "#508050", bg = "#102010" },
  green_murky = { fg = "#658278", bg = "#162e26" },
  green_pale = { fg="#00ff76", bg="#004420" },
  green_vivid = { fg="#00ff11", bg="#004c05" },
  grey_dark = { fg = "#666666", bg = "#111111" },
  grey_light = { fg = "#909090", bg = "#202020" },
  grey_middle = { fg = "#888888", bg = "#222222" },
  grey_menu = { fg = "#808080", bg = "#101010" },
  lavender = { fg = "#c0b0d0", bg = "#544d8c" },
  lavender_dark = { fg = "#c0b0d0", bg = "#280050" },
  lavender_lilac = { fg = "#9a79fc", bg = "#321f57" },
  lavender_spell = { sp = "#cc66cc" },
  lavender_violet = { fg ="#521cff", bg="#150842" },
  magenta = { fg = "#ff00bf", bg = "#3b0025" },
  magenta_dark = { fg = "#ff006b", bg = "#520022" },
  orange_bright = { fg = "#ffce00", bg = "#604e00" },
  orange_dark = { fg = "#c04000", bg = "#180800" },
  orange = { fg = "#ff9907", bg = "#8f4f00" },
  pale_yellow = { fg = "#eeeed3" },
  purple_muted = { fg = "#726b86", bg = "#1f1a2f" },
  red_bright = { fg="#ff0d00", bg="#610500" },
  red_pink = { fg = "#fe0058", bg = "#330000" },
  sky_blue = { fg = "#128fff", bg = "#04233e" },
  white = { fg = "#ffffff", bg = "#080808" },
  yellow_cursorline = { bg = "#2f314d" },
  yellow_spell = { sp = "#cccc66" },
  yellow = { fg = "#fce94f", bg = "#705d00" },
  yellow_light = { fg = "#fbffa1", bg = nil },
  yellow_maximum = { fg="#ffff00", bg="#616100" },
  yellow_sun = { fg = "#ffd500", bg = "#605000" },
}

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end

vim.o.background = "dark"
vim.g.colors_name = "neoprol"

local function set(name, opts)
  vim.api.nvim_set_hl(0, name, opts)
end

local function link(name, target)
  vim.api.nvim_set_hl(0, name, { link = target })
end

set("Normal", { fg = palette.white.fg, bg = palette.dark_blue.bg })
set("CursorLine", { bg = palette.yellow_cursorline.bg })

set("IncSearch", { fg = palette.yellow.fg, bg = palette.yellow.bg, bold = true })
set("Search", { fg = palette.yellow.fg, bg = palette.yellow.bg })
set("ErrorMsg", { fg = palette.red_pink.fg, bg = palette.dark_red.bg, bold = true })
set("WarningMsg", { fg = palette.orange.fg, bold = true })
set("ModeMsg", { fg = palette.dark_green.fg, bold = true })
set("MoreMsg", { fg = palette.white.fg, bold = true })
set("Question", { fg = palette.white.fg, bold = true })

set("StatusLine", { fg = palette.grey_middle.fg, bg = palette.grey_middle.bg, bold = true })
set("User1", { fg = palette.white.fg, bold = true })
set("User2", { fg = palette.white.fg, bold = true })
set("StatusLineNC", { fg = palette.grey_dark.fg, bg = palette.grey_middle.bg })
set("VertSplit", { fg = palette.grey_dark.fg, bg = palette.grey_middle.bg })
link("WinSeparator", "VertSplit")

set("WildMenu", { fg = palette.white.fg, bold = true })

set("MBENormal", { fg = palette.white.fg })
set("MBEChanged", { fg = palette.white.fg })
set("MBEVisibleNormal", { fg = palette.white.fg })
set("MBEVisibleChanged", { fg = palette.white.fg })

set("DiffText", { fg = palette.white.fg })
set("DiffChange", { fg = palette.white.fg })
set("DiffDelete", { fg = palette.white.fg })
set("DiffAdd", { fg = palette.white.fg })

set("Cursor", { fg = palette.green.fg, bg = palette.green.bg })
set("lCursor", { fg = palette.black.fg, bg = palette.dark_green.fg })
set("CursorIM", { fg = palette.black.fg, bg = palette.dark_green.fg })

set("Folded", { fg = palette.white.fg, italic = true })
set("FoldColumn", { fg = palette.white.fg })

set("Directory", { fg = palette.white.fg })
set("LineNr", { fg = palette.grey_dark.fg, bg = palette.grey_middle.bg })
set("CursorLineNr", { fg = palette.yellow.fg, bg = palette.yellow_cursorline.bg, bold = true })
set("NonText", { fg = palette.grey_dark.fg, bg = palette.grey_dark.bg, bold = true })
set("SpecialKey", { fg = palette.white.fg, bold = true })
set("Title", { fg = palette.white.fg, bold = true })
set("Visual", { fg = palette.pale_yellow.fg, bg = palette.lavender.bg })

set("Boolean", { fg = palette.blue_sky.fg })
set("Comment", { fg = palette.green_moss.fg, bg = palette.green_moss.bg })
set("Constant", { fg = palette.cyan.fg, bg = palette.cyan.bg })
set("Conditional", { fg = palette.blue_pale.fg, bg = palette.blue_pale.bg })
set("Function", { fg = palette.magenta.fg, bg = palette.magenta.bg })
set("String", { fg = palette.cyan_light.fg, bg = palette.cyan_light.bg })
set("Error", { fg = palette.red_pink.fg, bg = palette.red_pink.bg })
set("Identifier", { fg = palette.blue_pale.fg, bg = palette.blue_pale.bg })
set("Ignore", {})
set("Keyword", { fg = palette.grey_light.fg, bg = palette.grey_light.bg })
set("Label", { fg = palette.green_lime.fg, bg = palette.green_lime.bg })
set("Number", { fg = palette.yellow_light.fg })
set("PreProc", { fg = palette.lavender_dark.fg, bg = palette.lavender_dark.bg })
set("Special", { fg = palette.lavender_lilac.fg, bg = palette.lavender_lilac.bg })
set("SpecialChar", { fg = palette.white.fg })
set("Statement", { fg = palette.grey_light.fg, bg = palette.grey_light.bg })
set("Todo", { fg = palette.yellow_sun.fg, bg = palette.yellow_sun.bg, bold = true })
set("Type", { fg = palette.magenta.fg, bg = palette.magenta.bg })
set("Underlined", { fg = palette.white.fg, bold = true })
set("TaglistTagName", { fg = palette.white.fg, bold = true })

set("LspInlayHint", { fg = palette.orange_dark.fg, bg = palette.orange_dark.bg, italic = true })

set("perlSpecialMatch", { fg = palette.white.fg })
set("perlSpecialString", { fg = palette.white.fg })

link("javaScriptLabel", "Label")
link("javaScriptThis", "Number")

set("htmlStatement", { fg = palette.magenta.fg, bg = palette.magenta.bg })
set("htmlTag", { fg = palette.white.fg })

link("cssBraces", "Normal")
link("cssIdentifier", "Label")
link("cssClassName", "Label")
link("cssTagName", "Function")
link("cssBoxProp", "Special")
link("cssFontRender", "Special")
link("cssFontProp", "Special")
link("cssTextProp", "Special")
link("cssColorProp", "Special")
link("cssRenderProp", "Special")
link("cssgeneratedContentProp", "Special")
link("cssCommonAttr", "WarningMsg")
link("cssRenderAttr", "WarningMsg")
link("cssBoxAttr", "WarningMsg")

set("cBlock", {})
set("cBracket", {})
set("cComment", {})
set("cCommentL", {})
set("cConditional", { fg = palette.purple_muted.fg, bg = palette.purple_muted.bg })
set("cCppString", {})
set("cConstant", {})
set("cDefine", {})
set("cInclude", { fg = palette.lavender_violet.fg, bg = palette.lavender_violet.bg })
set("cIncluded", { fg = palette.blue_corn.fg, bg = palette.blue_corn.bg, bold = true })
set("cLabel", {})
set("cNumber", {})
set("cParen", {})
set("cPreCondit", { fg = palette.lavender_dark.fg, bg = palette.lavender_dark.bg, italic = true })
set("cPreProc", { fg = palette.lavender_dark.fg, bg = palette.lavender_dark.bg })
set("cRepeat", { fg = palette.green_murky.fg, bg = palette.green_murky.bg })
set("cStatement", {})
set("cStorageClass", { fg = palette.magenta_dark.fg, bg = palette.magenta_dark.bg })
set("cString", {})
set("cStructure", { fg = palette.green_pale.fg, bg = palette.green_pale.bg, bold = true })
set("cType", {})
set("cppAccess", { fg = palette.green_vivid.fg, bg = palette.green_vivid.bg })
set("cppBoolean", {})
set("cppCast", { fg = palette.yellow_maximum.fg, bg = palette.yellow_maximum.bg, bold = true })
set("cppConstant", {})
set("cppExceptions", {})
set("cppModifier", { fg = palette.red_bright.fg, bg = palette.red_bright.bg })
set("cppOperator", { fg = palette.orange_bright.fg, bg = palette.orange_bright.bg })
set("cppStorageClass", { fg = palette.magenta_dark.fg, bg = palette.magenta_dark.bg })
set("cppStatement", { fg = palette.sky_blue.fg, bg = palette.sky_blue.bg })
set("cppStructure", { fg = palette.green_pale.fg, bg = palette.green_pale.bg, bold = true })
set("cppType", { fg = palette.red_bright.fg, bg = palette.red_bright.bg })

set("SignColumn", { fg = palette.grey_dark.fg, bg = palette.grey_middle.bg })

set("Directory", { fg = palette.blue_pale.fg, bg = palette.blue_pale.bg })

link("vimCommand", "Special")
link("vimGroup", "WarningMsg")

set("Pmenu", { fg = palette.white.fg, bg = palette.grey_middle.bg })
set("PmenuSel", { fg = palette.white.fg, bg = palette.grey_dark.fg, bold = true })
set("PmenuSbar", { fg = palette.dark_green.fg, bg = palette.grey_middle.bg, bold = true })
set("PmenuThumb", { fg = palette.white.fg, bg = palette.grey_middle.bg, bold = true })

set("SpellBad", { sp = palette.red_pink.fg, undercurl = true })
set("SpellRare", { sp = palette.lavender_spell.sp, undercurl = true })
set("SpellLocal", { sp = palette.yellow_spell.sp, undercurl = true })
set("SpellCap", { sp = palette.cyan_spell.sp, undercurl = true })

set("MatchParen", { fg = palette.yellow.fg, bg = palette.yellow.bg })

set("CmpItemMenu", { fg = palette.grey_menu.fg, bg = palette.grey_menu.bg })

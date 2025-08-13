local M = {};

function M.setup()

	local colors = {
		black = "#030318",
		black1 = "#0a0b38",
		grey= "#B2BEB5",
		grey1 = "#404040",
		white = "#aeb9e8",
		white1 = "#B0C4DE",
		white2 = "#9c97d1",
		white3 = "#9682ba",
		pink = "#8f6ea3",
		pink1 = "#a27eb7",
		pink2 = "#836da5",
		pink3 = "#6a6086",
		pink4 = "#544c6a",
		teal = "#35aeab",
		teal1 = "#27999c",
		teal2 = "#638d96",
		teal3 = "#567b89",
		blue = "#39546d",
		blue1 = "#283f54",
		blue2 = "#13273e",
		red = "#FF6F61",
		red1 = "#E74C3C",
		red2 = "#D85A30",
		red3 = "#8A3B3B",
		yellow = "#F2C94C",
		yellow1 = "#F0E68C",
		orange = "#E74C3C",
		orange1 = "#D85A30",
		purple = "#7B0BB2",
	}

	local highlights = {

		Comment = {fg = colors.white3}, -- any comment

		Constant = {fg = colors.pink}, -- any constant
		String = {fg = colors.pink1}, -- a string constant: "this is a string"
		Character = {fg = colors.pink1}, -- a character constant: 'c', '\n'
		Number = {fg = colors.pink2}, -- a number constant: 234, 0xff
		Boolean = {fg = colors.pink2}, -- a boolean constant: TRUE, false
		Float = {fg = colors.pink2}, -- a floating point constant: 2.3e10

		Identifier = {fg = colors.teal1}, -- any variable name
		Function = {fg = colors.teal2}, -- function name (also: methods for classes)

		Statement = {fg = colors.white1}, -- any statement
		Conditional = {fg = colors.white1}, -- if, then, else, endif, switch, etc.
		Repeat = {fg = colors.white1}, -- for, do, while, etc.
		Label = {fg = colors.white1}, -- case, default, etc.
		Operator = {fg = colors.white1}, -- "sizeof", "+", "*", etc.
		Keyword = {fg = colors.white1}, -- any other keyword
		Exception = {fg = colors.white1}, -- try, catch, throw

		PreProc = {fg = colors.red2}, -- generic Preprocessor
		Include = {fg = colors.red2}, -- preprocessor #include
		Define = {fg = colors.red2}, -- preprocessor #define
		Macro = {fg = colors.red2}, -- same as Define
		PreCondit = {fg = colors.red2}, -- preprocessor #if, #else, #endif, etc.

		Type = {fg = colors.grey, bold = true}, -- int, long, char, etc.
		StorageClass = {fg = colors.grey, bold = true}, -- static, register, volatile, etc.
		Structure = {fg = colors.white1, bold = true}, -- struct, union, enum, etc.
		Typedef = {fg = colors.grey, bold = true}, -- a typedef

		Special = {fg = colors.blue1, bold = true}, -- any special symbol
		SpecialChar = {fg = colors.blue, bold = true}, -- special character in a constant
		Tag = {fg = colors.fg, bold = true}, -- you can use CTRL-] on this
		Delimiter = {fg = colors.fg, bold = true}, -- character that needs attention
		SpecialComment = {fg = colors.yellow, bold = true}, -- special things inside a comment
		Debug = {fg = colors.orange, bold = true}, -- debugging statements

		Underlined = {fg = colors.purple, underline = true}, -- text that stands out, HTML links

		Ignore = {fg = colors.blue2}, -- left blank, hidden  |hl-Ignore|

		Error = {fg = colors.white, bg = colors.red}, -- any erroneous construct

		Todo = {fg = colors.white3, bg = colors.yellow}, -- anything that needs extra attention; mostly the
		keywords = {fg = colors.yellow}, -- TODO FIXME and XXX

		Added = {fg = colors.teal}, -- added line in a diff
		Changed = {fg = colors.orange1}, -- changed line in a diff
		Removed = {fg = colors.red}, -- removed line in a diff

		Normal = {fg = colors.white, bg = colors.black},
	}

	for group, opts in pairs(highlights) do
		vim.api.nvim_set_hl(0, group, opts)
	end
end

return M

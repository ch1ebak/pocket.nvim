-- ▗▄▄▖  ▗▄▖  ▗▄▄▖▗▖ ▗▖▗▄▄▄▖▗▄▄▄▖   ▗▖  ▗▖▗▖  ▗▖▗▄▄▄▖▗▖  ▗▖
-- ▐▌ ▐▌▐▌ ▐▌▐▌   ▐▌▗▞▘▐▌     █     ▐▛▚▖▐▌▐▌  ▐▌  █  ▐▛▚▞▜▌
-- ▐▛▀▘ ▐▌ ▐▌▐▌   ▐▛▚▖ ▐▛▀▀▘  █     ▐▌ ▝▜▌▐▌  ▐▌  █  ▐▌  ▐▌
-- ▐▌   ▝▚▄▞▘▝▚▄▄▖▐▌ ▐▌▐▙▄▄▖  █  ▐▌ ▐▌  ▐▌ ▝▚▞▘ ▗▄█▄▖▐▌  ▐▌
--
-- github.com/ch1ebak

local o = vim.o
local opt = vim.opt
local cmd = vim.cmd
local api = vim.api
local g = vim.g

-- OPTIONS
-- Basic settings
require("vim._core.ui2").enable()
api.nvim_command("filetype plugin indent on")
o.fileencoding = "utf-8"

-- Editor settings
o.number = true -- Line numbers
o.relativenumber = true -- Relative line numbers
o.cursorline = false -- Highlight current line
o.wrap = true -- Line wrapping
o.scrolloff = 4 -- Keep n lines above/below cursor
o.sidescrolloff = 4 -- Keep n columns left/right of cursor
g.editorconfig = false
o.signcolumn = "yes:1"
o.confirm = true

-- Completion
o.autocomplete = false
opt.wildoptions = "pum"
o.pumborder = "rounded"
o.pummaxwidth = 40
o.completeopt = "menu,menuone,noselect"

-- Indentation
o.tabstop = 2 -- Tab width
o.softtabstop = 2 -- Indent width
o.shiftwidth = 2 -- Soft tab stop
o.expandtab = true -- Spaces instead of tabs
o.smartindent = true -- Smart auto-indenting
o.autoindent = true -- Copy indent from current line

-- Search settings
o.ignorecase = true -- Case insensitive search
o.smartcase = true -- Case sensitive if uppercase in search
o.hlsearch = false -- Search results highlighting
o.incsearch = true -- Show matches as you type

-- Visual settings
opt.termguicolors = true -- Enable 24-bit colors
opt.showmode = false -- Mode in command line
opt.conceallevel = 0 -- Hide markup
opt.concealcursor = "nc" -- Don't hide cursor line markup
opt.guicursor = "n-v-c-sm:block,i-ci-ve:ver25,r-cr-o:hor20,a:blinkwait700-blinkoff400-blinkon250-Cursor/lCursor"
opt.winborder = "rounded"
o.laststatus = 3

-- File handling
opt.backup = false -- Creating backup files
opt.swapfile = false -- Creating swap files
opt.undofile = true -- Persistent undo
opt.undodir = vim.fn.expand("~/.local/share/nvim/undodir") -- Undo directory
opt.updatetime = 250 -- Faster completion
opt.timeoutlen = 500 -- Key timeout duration
opt.autoread = true -- Auto reload files changed outside vim
opt.autowrite = false -- Don't auto save

-- Behavior settings
o.hidden = true -- Hidden buffers
opt.errorbells = false -- No error bells
opt.backspace = "indent,eol,start" -- Better backspace behavior
opt.mouse = "a" -- Mouse support
opt.clipboard:append("unnamedplus") -- System clipboard

-- Splits
opt.splitright = true
opt.splitbelow = true
opt.inccommand = "split"
o.linebreak = true
opt.breakindent = true
opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Netrw
g.netrw_keepdir = 0
g.netrw_banner = 1 -- Netrw banner
g.netrw_altv = 0 -- change from left splitting to right splitting
g.netrw_list_style = 3 -- tree style view in netrw
g.netrw_winsize = 20
g.netrw_localcopydircmd = "cp -r"

-- Treesitter
cmd("syntax off")
vim.api.nvim_create_autocmd("FileType", {
	callback = function(ev)
		pcall(vim.treesitter.start, ev.buf)
	end,
})

-- Highlight when yanking
api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function()
		vim.highlight.on_yank()
	end,
})

-- PLUGINS
cmd.packadd("nvim.undotree")
cmd.packadd("nvim.difftool")

-- UI
-- Color Scheme
o.background = "dark"
cmd("colorscheme default")

-- Transparency
api.nvim_set_hl(0, "Normal", { bg = "none" })
api.nvim_set_hl(0, "NormalNC", { bg = "none" })
api.nvim_set_hl(0, "EndOfBuffer", { bg = "none" })

-- Tabline
-- Based on https://www.rahuljuliato.com/posts/nvim-tabline
opt.showtabline = 2 -- Always show tabline (0=never, 1=when multiple tabs, 2=always)
opt.tabline = "" -- Use default tabline (empty string uses built-in)

api.nvim_set_hl(0, "TabLine", { bg = "NONE", fg = "#2c2e33" })
api.nvim_set_hl(0, "TabLineFill", { bg = "NONE" })
api.nvim_set_hl(0, "TabLinePillActiveLeft", { fg = "#aaedb7", bg = "#1c1d23" })
api.nvim_set_hl(0, "TabLinePillActiveText", { fg = "#1c1d23", bg = "#aaedb7" })
api.nvim_set_hl(0, "TabLinePillActiveRight", { fg = "#aaedb7", bg = "#1c1d23" })
api.nvim_set_hl(0, "TabLinePillInactiveLeft", { fg = "#4f5258", bg = "#1c1d23" })
api.nvim_set_hl(0, "TabLinePillInactiveText", { fg = "#1c1d23", bg = "#4f5258" })
api.nvim_set_hl(0, "TabLinePillInactiveRight", { fg = "#4f5258", bg = "#1c1d23" })

o.tabline = "%!v:lua.PillTabline()"

function _G.PillTabline()
	local s = ""
	local tabs = vim.api.nvim_list_tabpages()
	local current = vim.api.nvim_get_current_tabpage()

	for i, tab in ipairs(tabs) do
		local is_active = (tab == current)
		local hl_text = is_active and "%#TabLinePillActiveText#" or "%#TabLinePillInactiveText#"
		s = s .. hl_text .. " " .. i .. " "
		s = s .. "%#TabLine# "
	end

	return s
end

-- Statusline
-- Customized, based on https://nuxsh.is-a.dev/blog/custom-nvim-statusline.html
api.nvim_set_hl(0, "StatusBG", { bg = "#1c1d23", fg = "#ebeef5" })
api.nvim_set_hl(0, "StatusLineExtra", { fg = "#1c1d23", bg = "#aaedb7" })
api.nvim_set_hl(0, "StatusLineAccent", { fg = "#1c1d23", bg = "#aaedb7" })
api.nvim_set_hl(0, "StatuslineInsertAccent", { fg = "#1c1d23", bg = "#ffbcb5" })
api.nvim_set_hl(0, "StatuslineVisualAccent", { fg = "#1c1d23", bg = "#f4d88c" })
api.nvim_set_hl(0, "StatuslineCmdLineAccent", { fg = "#1c1d23", bg = "#9fd8ff" })
api.nvim_set_hl(0, "StatuslineReplaceAccent", { fg = "#1c1d23", bg = "#ffc3fa" })
api.nvim_set_hl(0, "StatuslineTerminalAccent", { fg = "#1c1d23", bg = "#83efef" })

local modes = {
	["n"] = "NORMAL",
	["no"] = "NORMAL",
	["v"] = "VISUAL",
	["V"] = "VISUAL LINE",
	[""] = "VISUAL BLOCK",
	["s"] = "SELECT",
	["S"] = "SELECT LINE",
	[""] = "SELECT BLOCK",
	["i"] = "INSERT",
	["ic"] = "INSERT",
	["R"] = "REPLACE",
	["Rv"] = "VISUAL REPLACE",
	["c"] = "COMMAND",
	["cv"] = "VIM EX",
	["ce"] = "EX",
	["r"] = "PROMPT",
	["rm"] = "MOAR",
	["r?"] = "CONFIRM",
	["!"] = "SHELL",
	["t"] = "TERMINAL",
}

local function mode()
	local current_mode = vim.api.nvim_get_mode().mode
	return string.format(" %s ", modes[current_mode]):upper()
end

local function update_mode_colors()
	local current_mode = vim.api.nvim_get_mode().mode
	local mode_color = "%#StatusLineAccent#"
	if current_mode == "n" then
		mode_color = "%#StatuslineAccent#"
	elseif current_mode == "i" or current_mode == "ic" then
		mode_color = "%#StatuslineInsertAccent#"
	elseif current_mode == "v" or current_mode == "V" or current_mode == "" then
		mode_color = "%#StatuslineVisualAccent#"
	elseif current_mode == "R" then
		mode_color = "%#StatuslineReplaceAccent#"
	elseif current_mode == "c" then
		mode_color = "%#StatuslineCmdLineAccent#"
	elseif current_mode == "t" then
		mode_color = "%#StatuslineTerminalAccent#"
	end
	return mode_color
end

local function filepath()
	local fpath = vim.fn.fnamemodify(vim.fn.expand("%"), ":~:.:h")
	if fpath == "" or fpath == "." then
		return " "
	end

	return string.format(" %%<%s/", fpath)
end

local function filename()
	local fname = vim.fn.expand("%:t")
	if fname == "" then
		return ""
	end
	return fname .. " "
end

local function filetype()
	local filetype = vim.opt.filetype:get()

	local map = {
		conf = "  CONF",
		css = "  CSS",
		ghostty = "  GHOSTTY",
		help = " 󰋗 HELP",
		javascript = " 󰌞 JAVASCRIPT",
		javascriptreact = " 󰌞 JAVASCRIPT (react)",
		json = " 󰘦 JSON",
		jsonc = " 󰘦 JSONC",
		lisp = "  LISP",
		lua = " 󰢱 LUA",
		markdown = "  MARKDOWN",
		netrw = "  NETRW",
		nix = " 󱄅 NIX",
		org = "  ORG",
		orgagenda = "  ORG",
		php = " 󰌟 PHP",
		python = " 󰌠 PYTHON",
		rust = " 󱘗 RUST",
		sh = "  SH",
		text = " 󰀬 TEXT",
		toml = "  TOML",
		typescript = " 󰛦 TYPESCRIPT",
		typescriptreact = " 󰛦 TYPESCRIPT (react)",
		yaml = "  YAML",
		zig = "  ZIG",
	}

	local result = map[filetype] or string.upper(filetype)

	return result
end

local function lineinfo()
	if vim.bo.filetype == "alpha" then
		return ""
	end
	return " %l:%c "
end

Statusline = {}

Statusline.active = function()
	return table.concat({
		"%#Statusline#",
		update_mode_colors(),
		mode(),
		"%#StatusBG# ",
		filepath(),
		filename(),
		"%=%#StatusLineExtra#",
		filetype(),
		lineinfo(),
	})
end

function Statusline.inactive()
	return table.concat({
		"%#StatusBG# ",
		filepath(),
		filename(),
	})
end

function Statusline.short()
	return "%#StatusLineNC#   NvimTree"
end

api.nvim_exec(
	[[
  augroup Statusline
  au!
  au WinEnter,BufEnter * setlocal statusline=%!v:lua.Statusline.active()
  au WinLeave,BufLeave * setlocal statusline=%!v:lua.Statusline.inactive()
  au WinEnter,BufEnter,FileType NvimTree setlocal statusline=%!v:lua.Statusline.short()
  augroup END
]],
	false
)

-- KEYMAPS
-- Settings
g.mapleader = " "
g.maplocalleader = " "
local keymap = vim.keymap
local opts = { noremap = true, silent = true }

-- Config
keymap.set("n", "<leader>hr", ":restart<cr>", { desc = "Reload config" })

-- Find
keymap.set("n", "<leader><leader>", ":find ", { desc = "Find" }, opts)
keymap.set("n", "<leader>.", ":Lexplore<cr>", { desc = "Open Netrw - left split" }, opts)
keymap.set("n", "<leader>>", ":Explore<cr>", { desc = "Open Netrw" }, opts)

-- Files and folders
keymap.set("n", "<leader>fp", ":e ~/Projekty/pocket.nvim/init.lua<cr>", { desc = "Edit config" }, opts)
keymap.set("n", "<leader>fn", ":e ~/Dokumenty/notatki/<cr>:find ", { desc = "Find in the notes folder" }, opts)
keymap.set("n", "<leader>fg", ":e ~/Projekty/<cr>:find ", { desc = "Find in the Projects folder" }, opts)

-- Grep
keymap.set("n", "<leader>/", ":copen | :silent :grep ", { desc = "Grep" })
keymap.set("n", "]q", ":cnext<CR>")
keymap.set("n", "[q", ":cprev<CR>")

-- Buffers
keymap.set("n", "<leader>,", ":b ", { desc = "Buffers" }, opts)
keymap.set("n", "<leader><", ":buffers<CR>", { desc = "Buffers" }, opts)

-- Sessions
keymap.set("n", "<leader>ss", ":mksession! ~/.local/share/nvim/session/", { desc = "Save session" }, opts)
keymap.set("n", "<leader>sl", ":source ~/.local/share/nvim/session/", { desc = "Load session" }, opts)

-- Windows/Splits/Buffers
keymap.set("n", "<C-w>", ":q<CR>", { desc = "Close" })
keymap.set("n", "<C-n>", "<C-w>v", { desc = "Split window horizontally" })
keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })
keymap.set("n", "<C-t>", "<cmd>tabnew<CR>", { desc = "New tab" })
keymap.set("n", "<C-k>", "<cmd>tabn<CR>", { desc = "Next tab" })
keymap.set("n", "<C-j>", "<cmd>tabp<CR>", { desc = "Previous tab" })

-- Movement
keymap.set("n", "j", "gj", { desc = "Move by line - down" })
keymap.set("n", "k", "gk", { desc = "Move by line - up" })
keymap.set({ "n", "v" }, "gh", "^", { desc = "Go to the beginning line" })
keymap.set({ "n", "v" }, "gl", "$", { desc = "Go to the end of the line" })

-- Yanking
keymap.set("n", "Y", "y$", { desc = "Yank to end of line" })
keymap.set("n", "J", "mzJ`z", { desc = "Combine line with the one below" })
keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selected line down" })
keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selected line up" })

-- Search
keymap.set("n", "n", "nzzzv", { desc = "Better search next" }, opts)
keymap.set("n", "N", "Nzzzv", { desc = "Better search previous" }, opts)

-- Other
-- Duplicate and comment
local function duplicate_and_comment()
	local esc = vim.api.nvim_replace_termcodes("<Esc>", true, false, true)
	vim.api.nvim_feedkeys(esc, "x", false)
	local start_line = vim.fn.line("'<")
	local end_line = vim.fn.line("'>")
	vim.cmd(start_line .. "," .. end_line .. "yank")
	vim.cmd((end_line + 1) .. "put")
	vim.api.nvim_feedkeys("gv", "n", false)
	vim.api.nvim_feedkeys("gc", "v", false)
end

keymap.set("v", "yc", duplicate_and_comment, { noremap = true, desc = "Duplicate selection and comment original" })
keymap.set("n", "yc", "yy<cmd>normal gcc<CR>p", { desc = "Uncomment and Copy" }, opts)
keymap.set("n", "<leader>to", "gf<cmd>!feh %<CR><cmd>e#<CR>", { desc = "Open image using feh" }, opts)

-- Toggles
keymap.set("n", "<leader>tu", ":Undotree<cr>", { desc = "Undotree" }, opts)

-- Copy Full File-Path
vim.keymap.set("n", "<leader>yc", function()
	local path = vim.fn.expand("%:p")
	vim.fn.setreg("+", path)
	print("file:", path)
end)

-- Autoclose
keymap.set("i", "(", "()<left>")
keymap.set("i", "[", "[]<left>")
keymap.set("i", "{", "{}<left>")
keymap.set("i", "<", "<><left>")

-- Focus split
keymap.set("n", "<C-o>", function()
	local win = vim.api.nvim_get_current_win()
	local wwidth = vim.api.nvim_win_get_width(win)
	local wheight = vim.api.nvim_win_get_height(win)

	local tab_width = vim.o.columns
	local tab_height = vim.o.lines - vim.o.cmdheight

	local focused = wwidth >= tab_width * 0.9 and wheight >= tab_height * 0.9
	if focused then
		vim.cmd("wincmd =") --equalize all win size
	else
		vim.cmd("wincmd |")
		vim.cmd("wincmd _")
	end
end)

-- Terminal
vim.api.nvim_create_autocmd("TermOpen", {
	group = vim.api.nvim_create_augroup("custom-term-open", { clear = true }),
	callback = function()
		vim.opt.number = false
		vim.opt.relativenumber = false
	end,
})

vim.keymap.set("n", "<space>pt", function()
	vim.cmd.vnew()
	vim.cmd.term()
	vim.cmd.wincmd("J")
	vim.api.nvim_win_set_height(0, 6)
end)

-- Find
-- Pretty much copy-pasted from https://dev.to/cherryramatis/native-fuzzy-finder-in-neovim-with-lua-and-cool-bindings-1mn5
-- Requires nightly (0.12)
if vim.fn.executable("rg") == 1 then
	function _G.RgFindFiles(cmdarg, _cmdcomplete)
		local fnames = vim.fn.systemlist('rg --files --hidden --color=never --glob="!.git"')
		if #cmdarg == 0 then
			return fnames
		else
			return vim.fn.matchfuzzy(fnames, cmdarg)
		end
	end

	vim.o.findfunc = "v:lua.RgFindFiles"
end

local function is_cmdline_type_find()
	local cmdline_cmd = vim.fn.split(vim.fn.getcmdline(), " ")[1]

	return cmdline_cmd == "find" or cmdline_cmd == "fin"
end

vim.api.nvim_create_autocmd({ "CmdlineChanged", "CmdlineLeave" }, {
	pattern = { "*" },
	group = vim.api.nvim_create_augroup("CmdlineAutocompletion", { clear = true }),
	callback = function(ev)
		local function should_enable_autocomplete()
			local cmdline_cmd = vim.fn.split(vim.fn.getcmdline(), " ")[1]

			return is_cmdline_type_find() or cmdline_cmd == "help" or cmdline_cmd == "h"
		end

		if ev.event == "CmdlineChanged" and should_enable_autocomplete() then
			vim.opt.wildmode = "noselect:lastused,full"
			vim.fn.wildtrigger()
		end

		if ev.event == "CmdlineLeave" then
			vim.opt.wildmode = "full"
		end
	end,
})

vim.keymap.set("c", "<C-e>", "<home><s-right><c-w>edit<end>", { desc = "Change command to :edit" })
vim.keymap.set("c", "<C-d>", function()
	if not is_cmdline_type_find() then
		vim.notify("This binding should be used with :find", vim.log.levels.ERROR)
		return
	end

	local cmdline_arg = vim.fn.split(vim.fn.getcmdline(), " ")[2]

	if vim.uv.fs_realpath(vim.fn.expand(cmdline_arg)) == nil then
		vim.notify("The second argument should be a valid path", vim.log.levels.ERROR)
		return
	end

	local keys = vim.api.nvim_replace_termcodes("<C-U>edit " .. vim.fs.dirname(cmdline_arg), true, true, true)
	vim.fn.feedkeys(keys, "c")
end, { desc = "Edit the dir for the path" })

vim.keymap.set("c", "<C-n>", "<home><s-right><c-w>vs<end><CR>", { desc = "Change command to :vs" })
vim.keymap.set("c", "<C-t>", "<home><s-right><c-w>tabe<end><CR>", { desc = "Change command to :tabe" })

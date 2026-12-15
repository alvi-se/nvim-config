require("toggleterm").setup({
	open_mapping = "<Leader>t",
	insert_mappings = false,
	terminal_mappings = false,
	shade_terminals = false,
	autochdir = true,
	highlights = {
		Normal = {
			guibg = "#0f1012",
		},
		NormalFloat = {
			guibg = "#0f1012",
		},
		FloatBorder = {
			guibg = "#0f1012",
		},
	},
})

local Terminal = require("toggleterm.terminal").Terminal
local lazygit = Terminal:new({
	cmd = "lazygit",
	display_name = "Lazygit",
	hidden = true,
	direction = "float",
})

vim.keymap.set("n", "<leader>G", function()
		lazygit:toggle()
	end,
	{
		silent = true,
		desc = "Open Lazygit in floating terminal"
	})

local btop = Terminal:new({
	cmd = "btop",
	hidden = true,
	direction = "float",
})

vim.keymap.set("n", "<leader>B", function()
		btop:toggle()
	end,
	{
		silent = true,
		desc = "Open btop in floating terminal"
	})

local lazydocker = Terminal:new({
	cmd = "lazydocker",
	display_name = "Lazydocker",
	hidden = true,
	direction = "float",
})


vim.keymap.set("n", "<leader>D", function()
		lazydocker:toggle()
	end,
	{
		silent = true,
		desc = "Open Lazydocker in floating terminal"
	})


function TypstWatch()
	-- Quotes the name of files, to be used in commands
	-- Yeah not the most secure solution, but I am deciding what to run
	-- in the first place
	local function shell_quote(s)
		return "'" .. (s:gsub("'", "'\\''")) .. "'"
	end

	local typ_filename = vim.api.nvim_buf_get_name(0)
	-- Check file extension to be .typ
	if typ_filename:find(".typ", typ_filename:len() - 4) == nil then
		error("Trying to compile a non-Typst file")
	end

	-- Extract name withoute extension (remove .typ suffix)
	local base_name = typ_filename:sub(1, typ_filename:len() - 4)
	-- Put .pdf suffix, to open in Zathura
	local pdf_name = base_name .. ".pdf"

	-- This terminal watches the file and compiles it when it changes
	local compiler_term = Terminal:new({
		cmd = "typst watch " .. shell_quote(typ_filename),
		hidden = true,
		direction = "horizontal"
	})

	-- This terminal opens Zathura to view the PDF
	local viewer_term = Terminal:new({
		cmd = "zathura " .. shell_quote(pdf_name),
		hidden = true,
		direction = "horizontal"
	})

	-- term:spawn() runs in background
	compiler_term:spawn()
	viewer_term:spawn()
end

-- Group all autocmd of ToggleTerm
local grp = vim.api.nvim_create_augroup("ToggleTerm", { clear = true})

vim.api.nvim_create_autocmd("FileType", {
	group = grp,
	pattern = "typst",
	callback = function (args)
		vim.keymap.set("n", "<LocalLeader>r", TypstWatch, {
			desc = "Compile Typst file and view in Zathura"
		})
	end
})


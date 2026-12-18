-- 最下面的状态栏
local lualine = pRequire("lualine")

if lualine then
	-- 透明状态栏主题：b/c 段（文件名、编码、文件类型等）不再画底色，直接透出 Ghostty 背景；
	-- 只保留当前模式的 a 段小色块作为强调，inactive 的整个状态栏也透明。
	local charcoal_theme = {
		normal = {
			a = { fg = "#1e1e1e", bg = "#80a0ff", gui = "bold" },
			b = { fg = "#d0d0d0", bg = "NONE" },
			c = { fg = "#d0d0d0", bg = "NONE" },
		},
		insert = {
			a = { fg = "#1e1e1e", bg = "#c6c6c6", gui = "bold" },
			b = { fg = "#d0d0d0", bg = "NONE" },
			c = { fg = "#d0d0d0", bg = "NONE" },
		},
		visual = {
			a = { fg = "#1e1e1e", bg = "#ae81ff", gui = "bold" },
			b = { fg = "#d0d0d0", bg = "NONE" },
			c = { fg = "#d0d0d0", bg = "NONE" },
		},
		replace = {
			a = { fg = "#1e1e1e", bg = "#ff5189", gui = "bold" },
			b = { fg = "#d0d0d0", bg = "NONE" },
			c = { fg = "#d0d0d0", bg = "NONE" },
		},
		command = {
			a = { fg = "#1e1e1e", bg = "#e5c07b", gui = "bold" },
			b = { fg = "#d0d0d0", bg = "NONE" },
			c = { fg = "#d0d0d0", bg = "NONE" },
		},
		terminal = {
			a = { fg = "#1e1e1e", bg = "#2bbac5", gui = "bold" },
			b = { fg = "#d0d0d0", bg = "NONE" },
			c = { fg = "#d0d0d0", bg = "NONE" },
		},
		inactive = {
			a = { fg = "#8a8a8a", bg = "NONE", gui = "bold" },
			b = { fg = "#8a8a8a", bg = "NONE" },
			c = { fg = "#8a8a8a", bg = "NONE" },
		},
	}
	lualine.setup({
		options = {
			-- https://github.com/nvim-lualine/lualine.nvim/blob/master/THEMES.md
			theme = charcoal_theme,
			component_separators = {
				left = "|",
				right = "|",
			},
			-- https://github.com/ryanoasis/powerline-extra-symbols
			section_separators = {
				left = " ",
				right = "",
			},
		},
		sections = {
			lualine_c = {
				{
					"filename",
					file_status = true, -- displays file status (readonly status, modified status)
					path = 1, -- 0 = just filename, 1 = relative path, 2 = absolute path
				},
			},

			-- lualine_a = {
			-- },
			lualine_x = {
				{
					'searchcount',
					maxcount = 99999,
					timeout = 500,
				},
				"filesize",
				"encoding",
				"filetype",
			},
		},
	})
end

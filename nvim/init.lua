-- 禁用旧 netrw，让 Neovim 0.13 内置的 dir.lua 接管目录浏览。
-- 必须在启动早期设置：nvim-tree 是懒加载的，等它 setup 时再设置就太晚了。
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("functions")
require("native-config")
require("autocmds")
-- lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.print("下载Lazy中，请等待。。。")
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
else
	vim.opt.rtp:prepend(lazypath)
	require("lazy").setup(require("plugin-list"))
end

-- 引入vimscript start
local nvim_config_dir = vim.fn.stdpath('config')
vim.cmd('source ' .. nvim_config_dir .. '/vimscript/argtextobj.vim')
-- 引入vimscript end

-- Download-free work baseline: deliberately independent of personal LazyVim.
-- No plugin manager, AI integrations, runtime installers or network startup.
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
vim.g.loaded_python3_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_perl_provider = 0

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.termguicolors = true
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.scrolloff = 4
vim.opt.signcolumn = "yes"
vim.opt.mouse = "a"
vim.opt.completeopt = { "menu", "menuone", "noselect" }
vim.cmd.colorscheme("habamax")

vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")
vim.keymap.set("n", "<leader>w", "<cmd>write<CR>", { desc = "Save" })
vim.keymap.set("n", "<leader>e", "<cmd>Explore<CR>", { desc = "Files (netrw)" })
vim.keymap.set("n", "<leader>bb", "<cmd>buffers<CR>:buffer ", { desc = "Buffers" })
for key, direction in pairs({ h = "h", j = "j", k = "k", l = "l" }) do
  vim.keymap.set("n", "<C-" .. key .. ">", "<C-w>" .. direction)
end
if vim.fn.executable("rg") == 1 then
  vim.opt.grepprg = "rg --vimgrep --smart-case --"
  vim.opt.grepformat = "%f:%l:%c:%m"
end

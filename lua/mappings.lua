


require "nvchad.mappings"

local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Normal Mode: Enter command mode with ;
map("n", ";", ":", { desc = "CMD enter command mode" })

-- Insert Mode: Exit to normal with 'jk'
map("i", "jk", "<ESC>")

-- Vertical Split with 'sv'
map("n", "sv", ":vsplit<CR>", opts)

-- Terminal Mode: Exit to normal with 'bb'
map("t", "ii", "<C-\\><C-N>", opts)

-- Normal Mode: Move to next window with 'nn'
map("n", "nn", "<C-w>w", opts)

-- Telescope: Find files with ';f'
map("n", ";f", "<cmd>Telescope find_files<CR>", opts)

-- Telescope: Find all files including hidden/ignored with ';;'
map("n", ";;", "<cmd>Telescope find_files follow=true no_ignore=true hidden=true<CR>", opts)

-- Toggle terminal (horizontal) with Ctrl + /
map({ "n", "t" }, "<C-_>", function()
  require("nvchad.term").toggle { pos = "sp", id = "htoggleTerm" }
end, { desc = "Toggle horizontal terminal" })

-- Open new tab (like a new window)
map("n", "tt", ":tabnew<CR>", { desc = "New tab (window)" })

-- Close current tab
map("n", "tc", ":tabclose<CR>", { desc = "Close tab" })

-- Move between tabs
map("n", "<C-j>", ":tabnext<CR>", { desc = "Next tab" })
map("n", "<C-k>", ":tabprevious<CR>", { desc = "Previous tab" })


--map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")



require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set
local unmap = vim.keymap.del

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map("n", "<leader>fb", ":Telescope buffers initial_mode=normal<CR>")
map(
  "n",
  "<leader>fw",
  ":lua require('telescope').extensions.live_grep_args.live_grep_args()<CR>",
  { desc = "Telescope live grep args" }
)
map(
  "n",
  "<leader>fg",
  ":lua require('telescope-live-grep-args.shortcuts').grep_word_under_cursor()<CR>",
  { desc = "Telescope grep word under cursor" }
)
map("n", "<leader>gt", ":Telescope git_status initial_mode=normal<CR>", { desc = "Telescope Git status" })
map("n", "<leader>gc", ":CopilotChat<CR>", { desc = "GitHub Copilot chat" })
map("n", "<leader>gm", ":CopilotChatModels<CR>", { desc = "GitHub Copilot select models" })
map("n", "<leader>yp", ":let @+=expand('%:~:.')<CR>", { desc = "Copy relative path to clipboard" })
map("t", "<Esc>", "<C-\\><C-n>", { desc = "Enter terminal nomal mode" })
map("n", "<C-p>", ":lua require('nvchad.tabufline').move_buf(1)<CR>", { desc = "Move buffer right" })
map("n", "<C-q>", ":lua require('nvchad.tabufline').move_buf(-1)<CR>", { desc = "Move buffer left" })
unmap("i", "<C-h>")

-- ctrl+h/j/k/l: move between splits, and past the edge into the next Rex pane.
-- Rex's init.lua forwards these keys to (n)vim instead of moving pane focus.
for key, dir in pairs { h = "left", j = "down", k = "up", l = "right" } do
  map("n", "<C-" .. key .. ">", function()
    local win = vim.api.nvim_get_current_win()
    vim.cmd("wincmd " .. key)
    if vim.api.nvim_get_current_win() == win and vim.env.REX_BLOCK and vim.fn.executable "rex" == 1 then
      vim.system { "rex", "focus", dir }
    end
  end, { desc = "Switch window or Rex pane " .. dir })
end
map("n", "<leader>rs", function()
  local file = vim.fn.expand "%"
  local line = vim.fn.line "."
  print(file .. ":" .. line)
  require("nvchad.term").runner {
    id = "rspec",
    pos = "vsp",
    size = 0.5,
    cmd = function()
      local cmd_prefix
      if vim.env.USE_DIP then
        cmd_prefix = "dip rspec "
      else
        cmd_prefix = "bundle exec rspec "
      end
      return cmd_prefix .. file .. ":" .. line
    end,
  }
end, { desc = "Rspec current line" })

map("n", "gl", function()
  vim.diagnostic.open_float { border = "rounded" }
end, { desc = "LSP floating diagnostics" })

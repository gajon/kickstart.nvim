vim.pack.add { 'https://github.com/oligot/rex-runner.nvim' }

local builtin = require("rex-runner")

builtin.setup {
  split = "right",   -- right, left, above, below
  ratio = 25,        -- percent of the split given to the runner
  label = "runner",  -- Rex block label
  default_maps = false,
}

local map = function(lhs, fn, desc, mode) vim.keymap.set(mode or "n", lhs, fn, { desc = desc }) end
--map("<leader>or", builtin.open, "Open runner")
--map("<leader>sc", builtin.send_command, "Send command to runner")
--map("<leader>sl", builtin.send_lines, "Send lines to runner", { "n", "v" })
--map("<leader>sf", builtin.send_file, "Send file path to runner")
--map("<leader>cr", builtin.clear, "Clear runner")
--map("<leader>fr", builtin.focus, "Focus runner")
--map("<leader>kr", builtin.kill, "Kill runner")
--map("<leader>dr", builtin.detach, "Detach runner")
--map("<leader>va", builtin.attach, "Attach to runner")

map("<C-c>v", builtin.attach, "Attach to runner")

-- Normal mode: send the paragraph under the cursor, like vim-slime.
map("<C-c><C-c>", function()
  if vim.api.nvim_get_current_line():match("^%s*$") then return end

  local view = vim.fn.winsaveview()
  vim.cmd("normal! vip")
  builtin.send_lines()
  vim.fn.winrestview(view)
end, "Send paragraph to runner")

-- Visual mode: send only the selected lines.
map("<C-c><C-c>", builtin.send_lines, "Send selected lines to runner", "x")

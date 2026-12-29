-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set({ "n", "x" }, "<leader>yr", function()
  local path = vim.fn.expand("%:.")
  if path == "" or vim.bo.buftype ~= "" then
    vim.notify("No file to copy a reference for", vim.log.levels.WARN)
    return
  end

  local mode = vim.fn.mode()
  if mode == "v" or mode == "V" or mode == "\22" then
    local a, b = vim.fn.line("v"), vim.fn.line(".")
    local first, last = math.min(a, b), math.max(a, b)
    path = path .. (first == last and (":" .. first) or (":" .. first .. "-" .. last))
    vim.cmd.normal({ args = { "\27" }, bang = true })
  end

  vim.fn.setreg("+", path, "v")
  vim.notify("Copied " .. path)
end, { desc = "Copy file reference" })

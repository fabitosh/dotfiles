-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Gentle auto-save on FocusLost / BufLeave without running autoformat (keeps undo history intact)
local autosave_excluded_ft = {
  gitcommit = true,
  gitrebase = true,
}

local function gentle_save(buf)
  if vim.g.autosave_enabled == false or not vim.api.nvim_buf_is_valid(buf) then
    return
  end
  local bo = vim.bo[buf]
  if not bo.modified or bo.readonly or not bo.modifiable or bo.buftype ~= "" then
    return
  end
  if autosave_excluded_ft[bo.filetype] then
    return
  end
  local name = vim.api.nvim_buf_get_name(buf)
  if name == "" or name:match("^%w+://") then
    return
  end

  local prev_autoformat = vim.b[buf].autoformat
  vim.b[buf].autoformat = false
  pcall(vim.api.nvim_buf_call, buf, function()
    vim.cmd("silent! update")
  end)
  vim.b[buf].autoformat = prev_autoformat
end

local autosave_group = vim.api.nvim_create_augroup("user_gentle_autosave", { clear = true })

vim.api.nvim_create_autocmd("BufLeave", {
  group = autosave_group,
  callback = function(event)
    gentle_save(event.buf)
  end,
})

vim.api.nvim_create_autocmd("FocusLost", {
  group = autosave_group,
  callback = function()
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
      if vim.api.nvim_buf_is_loaded(buf) then
        gentle_save(buf)
      end
    end
  end,
})

-- Disable autoformat-on-save for Markdown (manual formatting still available via <leader>cf)
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("user_markdown_no_autoformat", { clear = true }),
  pattern = { "markdown", "markdown.mdx" },
  callback = function(event)
    vim.b[event.buf].autoformat = false
  end,
})

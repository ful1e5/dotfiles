local M = {}

-- Filetypes that prettier (via efm) can format
local prettier_filetypes = {
  typescript = true,
  javascript = true,
  typescriptreact = true,
  javascriptreact = true,
  yaml = true,
  json = true,
  html = true,
  scss = true,
  css = true,
  markdown = true,
}

local function has_efm(bufnr)
  for _, client in ipairs(vim.lsp.get_clients({ bufnr = bufnr })) do
    if client.name == 'efm' and client.supports_method('textDocument/formatting') then
      return true
    end
  end
  return false
end

-- Format the current buffer.
-- Priority: prettier (via efm) when the filetype supports it and efm is attached;
-- otherwise efm's configured formatter (stylua/black/etc.) if efm is attached;
-- otherwise fall back to Tree-sitter re-indent (gg=G) preserving cursor position.
function M.format()
  local bufnr = 0
  local ft = vim.bo.filetype

  if has_efm(bufnr) then
    local formatter = prettier_filetypes[ft] and 'prettier' or 'efm'
    vim.lsp.buf.format({
      bufnr = bufnr,
      async = true,
      filter = function(c)
        return c.name == 'efm'
      end,
    })
    vim.notify('Formatted with ' .. formatter .. ' (efm)', vim.log.levels.INFO)
    return
  end

  -- Fallback: re-indent using Tree-sitter grammar, cursor position preserved
  local view = vim.fn.winsaveview()
  vim.cmd('normal! gg=G')
  vim.fn.winrestview(view)
  vim.notify('Re-indented with Tree-sitter (no formatter attached)', vim.log.levels.INFO)
end

return M
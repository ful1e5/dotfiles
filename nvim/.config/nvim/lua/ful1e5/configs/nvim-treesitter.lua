local M = {}

function M.setup()
  -- 1. Setup the rewritten nvim-treesitter for Neovim 0.12
  local status_ok, ts = pcall(require, 'nvim-treesitter')
  if status_ok then
    -- Neovim 0.12 handles highlighting natively, but you tell the plugin 
    -- which parsers you want it to manage and install.
    ts.setup({
      -- Specify parsers to install
      install = { "lua", "vim", "vimdoc", "query", "javascript", "typescript", "html", "markdown", "markdown_inline" },
    })
  else
    vim.notify('Failed to load rewritten nvim-treesitter: ' .. tostring(ts), vim.log.levels.WARN)
  end

  -- 2. Setup Autotag
  local autotag_ok, autotag = pcall(require, "nvim-ts-autotag")
  if autotag_ok then
    autotag.setup()
  end

  -- 3. Setup Autopairs
  local autopairs_ok, autopairs = pcall(require, "nvim-autopairs")
  if autopairs_ok then
    autopairs.setup({
      check_ts = true, -- Still uses Treesitter integration under the hood
    })
  end


  vim.keymap.set("n", "<space>ff", function()
    pcall(require("ful1e5.formatter").format)
  end, { desc = "Format Document (Prettier / Tree-sitter)" })
end

return M

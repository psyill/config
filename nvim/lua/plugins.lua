local github = function(repository_name) return 'https://github.com/' .. repository_name end
vim.pack.add({
  github('equalsraf/neovim-gui-shim'), -- Support for Neovim-Qt GUI features.

  github('neovim/nvim-lspconfig'), -- Configurations for Nvim LSP

  -- The nvim-cmp autocompleter, with some sources.
  github('hrsh7th/cmp-nvim-lsp'), -- Neovim's LSP as a source.
  github('hrsh7th/cmp-buffer'), -- Searches the current buffer.
  github('hrsh7th/cmp-path'), -- File paths as sources.
  github('hrsh7th/nvim-cmp'), -- Nvim-Cmp autocompleter

  -- CopilotChat for Neovim
  github('nvim-lua/plenary.nvim'),
  github('CopilotC-Nvim/CopilotChat.nvim'),

  'file:///home/hans/code/lua/neovim-emoji',
})

require('CopilotChat').setup({
  model = 'auto',
  headers = {
    user = '🤓→',
    assistant = '🤡→',
    tool = '🔧→',
  },
  trusted_tools = {
    'file',
    'glob',
    'grep',
  },
  auto_fold = true,
})

-- Configure the nvim-cmp autocompleter.
local cmp = require('cmp')
cmp.setup {
  mapping = cmp.mapping.preset.insert({
    ['<C-Space>'] = cmp.mapping.complete(),
    ['<Tab>'] = cmp.mapping.select_next_item(),
    ['<S-Tab>'] = cmp.mapping.select_prev_item(),
    ['<C-e>'] = cmp.mapping.abort(),
    ['<C-j>'] = cmp.mapping.scroll_docs(1),
    ['<C-k>'] = cmp.mapping.scroll_docs(-1),
    ['<cr>'] = cmp.mapping.confirm(),
  }),
  sources = {
    { name = 'nvim_lsp' },
    { name = 'buffer' },
    { name = 'path' },
    { name = 'emoji' },
  }
}

-- Carries out an action on the current buffer in a new tab.
local in_new_tab = function(action)
  return function(...)
    local original_buffer = vim.api.nvim_get_current_buf()
    local pos = vim.api.nvim_win_get_cursor(0)
    vim.api.nvim_command('tabnew')
    local empty_buffer = vim.api.nvim_get_current_buf()
    vim.api.nvim_set_current_buf(original_buffer)
    vim.api.nvim_buf_delete(empty_buffer, { force=true })
    vim.api.nvim_win_set_cursor(0, pos)
    action(...)
  end
end

-- Use an on_attach function to only map the following keys
-- after the language server attaches to the current buffer
local on_attach = function(client, bufnr)
  -- Enable inlay hints if available.
  if client.server_capabilities.inlayHintProvider then
    vim.lsp.inlay_hint.enable(true, { bufnr=bufnr })
  end
  -- Mappings.
  --
  -- See `:help vim.lsp.*` for documentation on any of the below functions
  local float_border = { "┌", " " ,"┐", "│", "┘", " ", "└", "│" }
  local bufopts = { noremap=true, silent=true, buffer=bufnr }
  vim.keymap.set('n', '<F1>', function()
    vim.lsp.buf.hover({ border = float_border })
  end, bufopts)
  vim.keymap.set('n', '<F2>', vim.lsp.buf.rename, bufopts)
  vim.keymap.set('n', '<F3>', vim.lsp.buf.format, bufopts)
  vim.keymap.set('n', '<leader><F1>', function()
    vim.diagnostic.open_float({ border = float_border })
  end, bufopts)
  vim.keymap.set('n', '<leader>D', in_new_tab(vim.lsp.buf.declaration), bufopts)
  vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, bufopts)
  vim.keymap.set('n', '<leader>d', in_new_tab(vim.lsp.buf.definition), bufopts)
  vim.keymap.set('n', '<leader>i', in_new_tab(vim.lsp.buf.implementation), bufopts)
  vim.keymap.set('n', '<leader>r', vim.lsp.buf.references, bufopts)
  vim.keymap.set('n', '<leader>td', in_new_tab(vim.lsp.buf.type_definition), bufopts)
end

-- Setup lspconfig.
local capabilities = require('cmp_nvim_lsp').default_capabilities()
vim.lsp.config('clangd', {
  capabilities = capabilities,
  on_attach = on_attach,
})
vim.lsp.enable('clangd')
vim.lsp.config('kotlin_language_server', {
  capabilities = capabilities,
  on_attach = on_attach,
})
vim.lsp.config('pylsp',  {
  capabilities = capabilities,
  on_attach = on_attach,
  settings = {
    pylsp = {
      plugins = {
        black = {
          enabled = true,
        }
      }
    }
  }
})
vim.lsp.enable('pylsp')
vim.lsp.config('rust_analyzer',  {
  capabilities = capabilities,
  on_attach = on_attach,
  settings = {
    ['rust-analyzer'] = {
      check = {
        -- Run `cargo clippy` instead of `cargo check`.
        command = 'clippy',
        extra_args = {
          '--',
          '--no-deps',
          '--warn', 'clippy::pedantic',
        },
      },
    },
  },
})
vim.lsp.enable('rust_analyzer')
vim.lsp.config('zls',  {
  capabilities = capabilities,
  on_attach = on_attach,
})
vim.lsp.config('lua_ls',  {
  capabilities = capabilities,
  on_attach = on_attach,
  settings = {
    Lua = {
      runtime = {
        -- Tell the language server which version of Lua you're using (most likely LuaJIT in the case of Neovim)
        version = 'LuaJIT',
      },
      diagnostics = {
        -- Get the language server to recognize the `vim` global
        globals = {'vim'},
      },
      workspace = {
        -- Make the server aware of Neovim runtime files
        library = vim.api.nvim_get_runtime_file("", true),
      },
      -- Do not send telemetry data containing a randomized but unique identifier
      telemetry = {
        enable = false,
      },
    },
  },
})
vim.lsp.enable('lua_ls')

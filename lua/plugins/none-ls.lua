return {
  'nvimtools/none-ls.nvim',
  event = { 'BufReadPre', 'BufNewFile' },
  dependencies = {
    'nvim-lua/plenary.nvim',
    'nvimtools/none-ls-extras.nvim',
    'jayp0521/mason-null-ls.nvim',
  },
  config = function()
    local null_ls = require('null-ls')
    local formatting = null_ls.builtins.formatting
    local diagnostics = null_ls.builtins.diagnostics

    -- Setup mason-null-ls
    require('mason-null-ls').setup({
      ensure_installed = {
        'prettier',     -- JS/TS formatter
        'eslint_d',     -- JS/TS linter
        'shfmt',        -- Shell formatter
        'ruff',         -- Python formatter
        'clang-format', -- C/C++ formatter
        'stylua',       -- Lua formatter
      },
      automatic_installation = true,
    })

    local sources = {
      -- JavaScript / TypeScript / Web
      formatting.prettier.with({
        filetypes = {
          'javascript', 'typescript',
          'javascriptreact', 'typescriptreact',
          'json', 'html', 'yaml', 'markdown',
        },
      }),

      -- Python
      require('none-ls.formatting.ruff').with({
        extra_args = { '--extend-select', 'I' },
      }),
      require('none-ls.formatting.ruff_format'),

      -- C++
      formatting.clang_format,

      -- Lua
      formatting.stylua,

      -- Shell scripts
      formatting.shfmt.with({ args = { '-i', '2' } }),

      -- Terraform (optional)
      formatting.terraform_fmt,
    }

    -- Auto-format on save
    local augroup = vim.api.nvim_create_augroup('LspFormatting', {})

    null_ls.setup({
      sources = sources,
      on_attach = function(client, bufnr)
        if client.supports_method('textDocument/formatting') then
          vim.api.nvim_clear_autocmds({ group = augroup, buffer = bufnr })
          vim.api.nvim_create_autocmd('BufWritePre', {
            group = augroup,
            buffer = bufnr,
            callback = function()
              vim.lsp.buf.format({ async = false })
            end,
          })
        end
      end,
    })
  end,
}


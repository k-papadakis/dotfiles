local python_lsps = { "pyright", "basedpyright", "ty", "pyrefly" }

local servers = {
  hyprls = {},
  bashls = {},
  gitlab_ci_ls = {},
  yamlls = {
    settings = {
      yaml = {
        customTags = { "!reference sequence" }, -- gitlab syntax
      },
    },
  },
  jqls = {},
}

return {
  "neovim/nvim-lspconfig",
  opts = function(_, opts)
    opts.servers = vim.tbl_deep_extend("force", opts.servers or {}, servers)

    -- Only enable the Python LSP selected in config/options.lua.
    local selected = vim.g.lazyvim_python_lsp or "ty"
    if not vim.tbl_contains(python_lsps, selected) then
      vim.notify(
        ("unknown python LSP %q; expected one of: %s"):format(selected, table.concat(python_lsps, ", ")),
        vim.log.levels.WARN
      )
    end

    for _, name in ipairs(python_lsps) do
      opts.servers[name] = opts.servers[name] or {}
      opts.servers[name].enabled = name == selected
    end

    opts.servers.pyrefly.settings = {
      python = { pyrefly = { typeCheckingMode = "strict" } },
    }
  end,
}

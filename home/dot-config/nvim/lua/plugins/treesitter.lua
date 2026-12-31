return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "jq",
        "css",
        "latex",
        "scss",
        "svelte",
        "typst",
        "vue",
      })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    opts = function(_, opts)
      -- Free ]C/[C for multicursor navigation (]c/[c still jump to class starts)
      opts.move.keys.goto_next_end["]C"] = nil
      opts.move.keys.goto_previous_end["[C"] = nil
    end,
  },
}

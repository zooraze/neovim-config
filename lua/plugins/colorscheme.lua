local statusline_bg = "#010409"

local statusline_theme = {
  normal = {
    a = { fg = "#569cd6", bg = statusline_bg, gui = "bold" },
    b = { fg = "#8b949e", bg = statusline_bg },
    c = { fg = "#d4d4d4", bg = statusline_bg },
  },
  insert = {
    a = { fg = "#4ec9b0", bg = statusline_bg, gui = "bold" },
    b = { fg = "#8b949e", bg = statusline_bg },
    c = { fg = "#d4d4d4", bg = statusline_bg },
  },
  visual = {
    a = { fg = "#c586c0", bg = statusline_bg, gui = "bold" },
    b = { fg = "#8b949e", bg = statusline_bg },
    c = { fg = "#d4d4d4", bg = statusline_bg },
  },
  replace = {
    a = { fg = "#f44747", bg = statusline_bg, gui = "bold" },
    b = { fg = "#8b949e", bg = statusline_bg },
    c = { fg = "#d4d4d4", bg = statusline_bg },
  },
  command = {
    a = { fg = "#9cdcfe", bg = statusline_bg, gui = "bold" },
    b = { fg = "#8b949e", bg = statusline_bg },
    c = { fg = "#d4d4d4", bg = statusline_bg },
  },
  terminal = {
    a = { fg = "#4ec9b0", bg = statusline_bg, gui = "bold" },
    b = { fg = "#8b949e", bg = statusline_bg },
    c = { fg = "#d4d4d4", bg = statusline_bg },
  },
  inactive = {
    a = { fg = "#6e7681", bg = statusline_bg },
    b = { fg = "#6e7681", bg = statusline_bg },
    c = { fg = "#6e7681", bg = statusline_bg },
  },
}

local function remove_outer_padding(component, side)
  if type(component) ~= "table" then
    component = { component }
  end

  component.padding = side == "left" and { left = 0, right = 1 } or { left = 1, right = 0 }
  return component
end

return {
  {
    "Mofiqul/vscode.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      style = "dark",
      transparent = true,
      terminal_colors = true,
      italic_comments = true,
      italic_inlayhints = true,
      underline_links = true,
      disable_nvimtree_bg = true,
      group_overrides = {
        DashboardDesc = { fg = "#8b949e", bg = "NONE" },
        DashboardIcon = { fg = "#569cd6", bg = "NONE" },
        SnacksDashboardDesc = { fg = "#8b949e", bg = "NONE" },
        SnacksDashboardFile = { fg = "#8b949e", bg = "NONE" },
        SnacksDashboardIcon = { fg = "#569cd6", bg = "NONE" },
        SnacksDashboardSpecial = { fg = "#569cd6", bg = "NONE" },
        StatusLine = { fg = "#d4d4d4", bg = statusline_bg },
        StatusLineNC = { fg = "#6e7681", bg = statusline_bg },
        StatusLineTerm = { fg = "#d4d4d4", bg = statusline_bg },
        StatusLineTermNC = { fg = "#6e7681", bg = statusline_bg },
      },
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "vscode",
    },
  },
  {
    "nvim-lualine/lualine.nvim",
    optional = true,
    opts = function(_, opts)
      opts.options = opts.options or {}
      opts.options.theme = statusline_theme
      opts.options.component_separators = ""
      opts.options.section_separators = ""

      if opts.sections and opts.sections.lualine_a and opts.sections.lualine_a[1] then
        opts.sections.lualine_a[1] = remove_outer_padding(opts.sections.lualine_a[1], "left")
      end
      if opts.sections and opts.sections.lualine_z and opts.sections.lualine_z[#opts.sections.lualine_z] then
        local last = #opts.sections.lualine_z
        opts.sections.lualine_z[last] = remove_outer_padding(opts.sections.lualine_z[last], "right")
      end
    end,
  },
}

-- FILE: lua/plugins/render-markdown.lua
-- INFO: Markdown rendering highlights and heading configuration
--       Markdown 渲染高亮与标题配置

----------------------------------------------------- highlight --------------------------------------------------------
-- Title foreground colors | 标题前景色
local heading_fg = {
  "#d97a7c", -- red_500
  "#c5ab78", -- yellow_500
  "#9bc083", -- green_500
  "#85a0e2", -- blue_500
  "#75b0a8", -- cyan_500
  "#d36bd3", -- purplr_500
}

for level, fg in ipairs(heading_fg) do
  vim.api.nvim_set_hl(0, "@markup.heading." .. level .. ".markdown", { fg = fg })
  vim.api.nvim_set_hl(0, "RenderMarkdownH" .. level, { fg = fg })
end

-- Blue table header and border | 蓝色表头与边框
vim.api.nvim_set_hl(0, "RenderMarkdownTableHead", { fg = "#85a0e2" })

-- Blue quote icons from outer to inner | 由外到内的蓝色引用图标
local quote_fg = {
  "#a5bce7", -- blue_300
  "#8caaee", -- blue_400
  "#85a0e2", -- blue_500
  "#6d88cd", -- blue_600
  "#5b75af", -- blue_700
  "#4c618f", -- blue_800
}

for level, fg in ipairs(quote_fg) do
  vim.api.nvim_set_hl(0, "RenderMarkdownQuote" .. level, { fg = fg })
end
vim.api.nvim_set_hl(0, "@markup.quote", { fg = "#85a0e2" }) -- blue_500

-- Yellow inline code | 黄色行内代码
vim.api.nvim_set_hl(0, "RenderMarkdownCodeInline", { fg = "#cdb380" }) -- yellow_400

return {
  "MeanderingProgrammer/render-markdown.nvim",
  dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.nvim" },
  ---------------------------------------------------- config ----------------------------------------------------------
  config = function()
    local render_modes = { "n", "v", "V", "\22", "i", "no" }  -- 需要渲染的模式
    require("render-markdown").setup({
      enable = true,

      -- 统一删除左侧标志
      sign = {
        enabled = false
      },

      -- List bullets | 列表符号
      bullet = {
        render_modes = render_modes
      },

      -- Task checkboxes | 任务复选框
      checkbox = {
        render_modes = render_modes,
        unchecked = { icon = "󰄱 " },
        checked   = { icon = "󰄵 " },

        -- 自定义结构
        custom = {
          todo = {
            raw = "[-]",
            rendered = " ",
            highlight = 'RenderMarkdownUnchecked',
            scope_highlight = nil,
          },
        },
      },

      -- Horizontal rules | 水平分割线
      dash = {
        render_modes = render_modes,
      },

      -- Document concealment | 文档隐藏规则
      document = {
        render_modes = render_modes,
      },

      -- HTML tags and comments | HTML 标签与注释
      html = {
        render_modes = render_modes,
      },

      -- Indent guides | 缩进参考线
      indent = {
        render_modes = render_modes,
      },

      -- Inline ==highlights== | 行内高亮
      inline_highlight = {
        render_modes = render_modes,
      },

      -- LaTeX formulas | LaTeX 公式
      latex = {
        render_modes = render_modes,
      },

      -- Link icons | 链接图标
      link = {
        render_modes = render_modes,
      },

      -- Quotes and callouts | 引用与提示框
      quote = {
        render_modes = render_modes,
      },

      -- YAML frontmatter | YAML 元数据
      yaml = {
        render_modes = render_modes,
      },

      -- Headings | 标题
      heading = {
        enabled = true,
        render_modes = render_modes,
        backgrounds = {}, -- Disable heading background | 关闭标题背景
        icons = {"󰼏 ", "󰼐 ", "󰼑 ", "󰼒 ", "󰼓 ", "󰼔 ", "󰼕 ", "󰼖 ", "󰼗 ",},
      },

      -- Paragraphs | 段落
      paragraph = {
        enable = true,
        render_modes = render_modes,
      },

      -- Fenced code blocks | 围栏代码块
      code = {
        render_modes = render_modes,
      },

      -- Pipe tables | 管道表格
      pipe_table = {
        enable = true,
        render_modes = render_modes,
        preset = "round",  -- 圆角表格
      },
    })
  end,
}


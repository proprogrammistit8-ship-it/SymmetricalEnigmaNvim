return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  init = function()
    -- Регистрируем группы ДО загрузки which-key — это рекомендуемый способ.
    -- Тогда даже при загрузке on_keys группа уже будет известна.
    local wk = require("which-key")
    wk.add({
      { "<leader>e", group = "Explorer" },
      { "<leader>f", group = "Find/File" },
      { "<leader>b", group = "Buffers" },
      { "<leader>h", group = "Harpoon" },
      { "<leader>d", group = "Debug" },
      { "<leader>l", group = "LSP" },
      { "<leader>S", group = "Sessions" },
      { "<leader>t", group = "Terminal/Test" },
      { "<leader>u", group = "UI" },
    })
  end,
  ---@type wk.Opts
  opts = {
    icons = {
      breadcrumb = "»",   -- символ в верхней строке окна
      separator = " ",    -- разделитель между клавишей и описанием
      group = "+",        -- префикс для групп
    },
    win = {
      width = 60,          -- ширина окна в колонках
      height = { min = 4, max = 12 }, -- высота окна
      padding = { 1, 2 },  -- отступы внутри окна
      border = "rounded",  -- рамка: none | single | double | rounded | solid | shadow
    },
    layout = {
      spacing = 3,         -- расстояние между столбцами
      labels = { "ru" },   -- можно добавить свои лейблы
    },
    plugins = {
      marks = true,        -- показать закладки (`:marks`)
      registers = true,    -- показать регистры (`"`, `+`, ctrl-R)
      presets = { operators = false }, -- не показывать операторы (d/y), чтобы не мешать
    },
    normalize_keymap = true, -- перехватывать мапы, заданные через vim.keymap.set / nnoremap
    hidden = { "<silent>", "<cmd>", "<Cmd>", "<Plug>", "^:" }, -- скрыть «технические» части описаний
    show_help = true,      -- внизу показывать подсказку по нажатым клавишам
    triggers = "auto",     -- окно появляется автоматически после leader
  },
  keys = {
    {
      "<leader>?",
      function()
        require("which-key").show({ global = false })
      end,
      desc = "Показать локальные бинды текущий буфер",
    },
  },
}
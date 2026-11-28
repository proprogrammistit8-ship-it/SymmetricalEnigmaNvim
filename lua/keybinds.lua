-- which-key уже установлен через lua/plugins/whichkey.lua (lazy.nvim),
-- поэтому здесь только добавляем свои группы и хоткеи.
local wk = require("which-key")

wk.add({
    -- Группы (появятся в подсказке which-key)
    { "<leader>e", group = "Explorer" },
    { "<leader>f", group = "Find/File" },
    { "<leader>b", group = "Buffers" },
    { "<leader>q", desc = "Save & Quit",  nowait = true },
    { "<leader>w", desc = "Save" },

    -- Реальные мапы (обычный vim.keymap.set тоже работает с which-key,
    -- если задан desc — но через wk.add удобнее группировать)
    { "<leader>e", ":Neotree toggle<cr>", desc = "File Explorer" },
    { "<leader>q", ":wq<cr>" },
    { "<leader>w", ":w<cr>" },
})
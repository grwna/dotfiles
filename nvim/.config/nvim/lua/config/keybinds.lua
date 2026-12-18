-- Advanced keymappings (collection of plugin e)
local wk = require("which-key")

wk.add({
    -- superkey labeling
    { "<leader>f", group = "+Find" },
    { "<leader>sr", group = "+Search and Replace" },
    { "<leader>b", group = "+Buffers" },
    { "<leader>a", group = "+AI" },

    { "<leader>lz", "<cmd>Lazy<cr>", desc = "Open Lazy Menu" },
    { "<leader>sm", "<cmd>messages<cr>", desc = "Open System Messages" },

    -- editing
    { "<leader>yy", "<cmd>%y<cr>", desc = "Yank whole file" },
    { "<leader>yY", "<cmd>%y+<cr>", desc = "Yank whole file into system clipboard" },
    { "<leader>'", '"+', desc = "Register Prefix", mode = {"v", "n"} },


    -- buffers
    { "<leader>bb", "<cmd>b#<cr>", desc = "Go to most recent Buffer" },
    { "<leader>bh", "<cmd>bp<cr>", desc = "Go to the next Buffer in the list" },
    { "<leader>bl", "<cmd>bn<cr>", desc = "Go to the previous Buffer in the list" },

    -- command line
    { "<leader>:", "q:", desc = "Open Command Line Window" },

    -- harpoon
    {"<leader>1", hidden = true},
    {"<leader>2", hidden = true},
    {"<leader>3", hidden = true},
    {"<leader>4", hidden = true},

    -- quits
    { "<leader>qj", "<cmd>q!<cr>", desc = "Quit Neovim" , mode = {"v", "n"}},
    { "<leader>qa", "<cmd>qa!<cr>", desc = "Quit Neovim (all Windows)" , mode = {"v", "n"}},
    { "<leader>wq", "<cmd>wq<cr>", desc = "Quit Neovim and Save File" , mode = {"v", "n"}},
    { "<leader>ww", "<cmd>w<cr>", desc = "Save File" , mode = {"v", "n"}},

    -- other
    {"<leader>wr", "<cmd>set wrap!<cr>", desc= "Toggle Line Wrap", mode = {"v", "n"}},
    {"<leader>mf", ":!mdtbl<cr>", desc = "Format selected markdown table", mode = "v" , silent = true},
    {"<leader>bd", ":!dbclr<cr>", desc = "Delete debug db() lines", mode = "v", silent = true }
})

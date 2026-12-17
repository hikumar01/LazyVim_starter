return {
    {
        "Mofiqul/vscode.nvim",
        lazy = false,
        priority = 1000,
        opts = {},
    },
    { "LazyVim/LazyVim", opts = { colorscheme = "vscode" } },
    {
        "f-person/auto-dark-mode.nvim",
        opts = {
            set_dark_mode = function()
                require("vscode").load("dark")
            end,
            set_light_mode = function()
                require("vscode").load("light")
            end,
        },
    },
}

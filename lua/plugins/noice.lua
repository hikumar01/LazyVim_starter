return {
    {
        "folke/noice.nvim",
        opts = function(_, opts)
            opts.routes = opts.routes or {}
            table.insert(opts.routes, {
                filter = {
                    event = "msg_show",
                    kind = { "shell_cmd", "shell_out", "shell_err", "shell_ret" },
                },
                view = "popup",
                opts = {
                    replace = false,
                    merge = true,
                    close = { events = { "BufLeave" }, keys = { "q", "<CR>", "<Esc>" } },
                },
            })
        end,
    },
}

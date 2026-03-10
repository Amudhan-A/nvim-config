-- return {
--     "folke/tokyonight.nvim",
--     config = function()
--         vim.cmd("colorscheme tokyonight-night")
--     end,
-- }
--

return {
    "sainnhe/gruvbox-material",
    priority = 1000,
    config = function()
        vim.g.gruvbox_material_background = "medium" -- soft | medium | hard
        vim.cmd("colorscheme gruvbox-material")
    end,
}

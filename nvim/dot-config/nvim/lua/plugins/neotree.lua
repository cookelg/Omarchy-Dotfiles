return {
    "nvim-neo-tree/neo-tree.nvim",
    opts = {
        filesystem = {
            filtered_items = {
                visible = true,
            },
        },
        window = {
            mappings = {
                ["P"] = {
                    "toggle_preview",
                    config = {
                        use_float = false,
                        -- use_image_nvim = true,
                        -- use_snacks_image = true,
                        -- title = "NeoTree Preview",
                    }
                }
            }
        }
    },
}

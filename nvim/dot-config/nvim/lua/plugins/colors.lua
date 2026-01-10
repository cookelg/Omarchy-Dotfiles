return {
    "rebelot/kanagawa.nvim",
    lazy = false,
    priority = 1000,
    config = function()
        require("kanagawa").setup({
            overrides = function(colors)
                local theme = colors.theme
                local makeDiagnosticColor = function(color)
                    local c = require("kanagawa.lib.color")
                    return { fg = color, bg = c(color):blend(theme.ui.bg, 0.95):to_hex() }
                end

                return {
                    DiagnosticVirtualTextHint  = makeDiagnosticColor(theme.diag.hint),
                    DiagnosticVirtualTextInfo  = makeDiagnosticColor(theme.diag.info),
                    DiagnosticVirtualTextWarn  = makeDiagnosticColor(theme.diag.warning),
                    DiagnosticVirtualTextError = makeDiagnosticColor(theme.diag.error),
                    -- LspReferenceText = { bg = colors.palette.winterGreen, bold = true },
                    -- LspReferenceWrite = { bg = colors.palette.winterGreen, bold = true, underline = false },
                    LspReferenceText           = { bg = "NONE", bold = true, underline = true },
                    LspReferenceWrite          = { bg = "NONE", bold = true, underline = true },
                }
            end
        })
    end
}

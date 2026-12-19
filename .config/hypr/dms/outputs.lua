-- Per-output monitor rules — embedded sibling of the legacy outputs.conf fragment. Deploy writes ~/.config/hypr/dms/outputs.lua

-- Disposición de output.minikom.kdl, confirmada con niri msg outputs.
-- HDMI-A-2 está encendido: vertical a la izquierda, no desactivado.
hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@60", position = "0x0", scale = 1 })
hl.monitor({ output = "HDMI-A-2", mode = "1920x1080@60", position = "-1080x-420", scale = 1, transform = 1 })

-- Fallback oficial para otras salidas.
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

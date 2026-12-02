local wezterm = require 'wezterm'

local config = wezterm.config_builder()

config.font = wezterm.font_with_fallback {
  'Moralerspace Neon JPDOC',
  'Noto Sans Mono CJK JP',
}
config.font_size = 16
config.use_ime = true
-- Pass Ctrl keys to the IME too (ATOK-style Ctrl+K/L/U/I/O/P while converting)
config.macos_forward_to_ime_modifier_mask = 'SHIFT|CTRL'
config.enable_tab_bar = false -- tabs are handled by zellij
config.disable_default_key_bindings = true
-- Encode modified keys as CSI u so Ctrl+Enter is distinct from Enter
config.enable_csi_u_key_encoding = true

return config

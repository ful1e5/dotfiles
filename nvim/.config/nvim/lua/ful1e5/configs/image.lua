-- Inline image rendering (PNG/JPG/GIF/WEBP) using Kitty's graphics protocol.
-- Requires: kitty >= 28 (we have 0.51) and ImageMagick (`magick` CLI).
require('image').setup({
  backend = 'kitty',
  processor = 'magick_cli',

  integrations = {
    markdown = {
      enabled = true,
      clear_in_insert_mode = false,
      download_remote_images = true,
      -- Only draw the image the cursor sits on, in a floating popup,
      -- instead of painting every image in the document.
      only_render_image_at_cursor = true,
      only_render_image_at_cursor_mode = 'popup',
      filetypes = { 'markdown', 'vimwiki' },
    },
    asciidoc = { enabled = false },
    neorg = { enabled = false },
    rst = { enabled = false },
    typst = { enabled = false },
    html = { enabled = false },
    css = { enabled = false },
  },

  max_width = nil,
  max_height = nil,
  max_width_window_percentage = nil,
  max_height_window_percentage = 50, -- never taller than half the window
  scale_factor = 1.0,

  window_overlap_clear_enabled = true, -- hide images hidden by another window
  editor_only_render_when_focused = false,
  tmux_show_only_in_active_window = true,

  -- Opening an image file directly (`nvim image.png`) renders it as an image.
  hijack_file_patterns = { '*.png', '*.jpg', '*.jpeg', '*.gif', '*.webp', '*.avif' },
})

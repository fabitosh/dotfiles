-- Migrated from ~/Library/Application Support/com.mitchellh.ghostty/config

rex.bind("ctrl+n", "client.window.new")

rex.bind("ctrl+h", "pane.focus", { direction = "left" })
rex.bind("ctrl+j", "pane.focus", { direction = "down" })
rex.bind("ctrl+k", "pane.focus", { direction = "up" })
rex.bind("ctrl+l", "pane.focus", { direction = "right" })

rex.bind("ctrl+a>h", "pane.split", { direction = "left" })
rex.bind("ctrl+a>j", "pane.split", { direction = "down" })
rex.bind("ctrl+a>k", "pane.split", { direction = "up" })
rex.bind("ctrl+a>l", "pane.split", { direction = "right" })
rex.bind("ctrl+a>f", "pane.zoom")

rex.bind("ctrl+a>d", "pane.close")

rex.bind("ctrl+a>shift+l", "client.tab.next")
rex.bind("ctrl+a>shift+h", "client.tab.previous")

rex.bind("ctrl+a>r", "client.config.reload")

-- ctrl+a starts a sequence; pressing it twice sends ctrl+a to the program
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })

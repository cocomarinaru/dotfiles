-- Debugger setup (nvim-dap and its UI panels). Not loaded at startup: the
-- first `require 'custom.debugger'` runs this file, later ones reuse it.
-- Loaded by the debug keys (lua/custom/plugins/java.lua), when the Java
-- server attaches (ftplugin/java.lua) and by the Rust debug key (rust.lua).
-- The plugins themselves are installed in lua/custom/plugins/java.lua.

local dap = require 'dap'
local dapui = require 'dapui'

dapui.setup()

-- Open the UI panels when a debug session starts, close them when it ends
dap.listeners.after.event_initialized['dapui_config'] = dapui.open
dap.listeners.before.event_terminated['dapui_config'] = dapui.close
dap.listeners.before.event_exited['dapui_config'] = dapui.close

-- Attach to a Quarkus dev-mode JVM (`./mvnw quarkus:dev` listens on 5005).
-- Main-class launch configs are added per project by ftplugin/java.lua.
dap.configurations.java = {
  {
    type = 'java',
    request = 'attach',
    name = 'Attach to Quarkus dev (port 5005)',
    hostName = '127.0.0.1',
    port = 5005,
  },
}

return { dap = dap, dapui = dapui }

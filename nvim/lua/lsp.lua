require("mason").setup()

vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = "go to definition" })
vim.keymap.set("n", "<leader>f", vim.lsp.buf.format, { desc = "format local buffer" })
vim.keymap.set("n", "<leader>df", vim.diagnostic.open_float, { desc = "show line diagnostics" })

vim.diagnostic.config({ virtual_text = true })

local configurations = {
    ["lua_ls"] = {
        settings = {
            Lua = {
                diagnostics = { globals = { "vim" } },
            },
        },
    },
    ["clangd"] = {
        init_options = {
            fallbackFlags = { "-std=c23" },
        },
        filetypes = { "c", "cpp", "objc", "objcpp" },
    },
}


for server, config in pairs(configurations) do
   vim.lsp.config(server, config)
end

vim.lsp.enable({
    "lua_ls",
    "clangd",
    "rust_analyzer",
})

-- debugging stuff
local dap = require("dap")
require("nvim-dap-virtual-text").setup()


dap.adapters.gdb = {
  type = "executable",
  command = "gdb",
  args = { "--interpreter=dap", "--eval-command", "set print pretty on" }
}

dap.configurations.c = {
  {
    name = "launch",
    type = "gdb",
    request = "launch",
    program = function()
      return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
    end,
    args = {}, -- provide arguments if needed
    cwd = "${workspaceFolder}",
    stopAtBeginningOfMainSubprogram = false,
  },
  {
    name = "select and attach to process",
    type = "gdb",
    request = "attach",
    program = function()
      return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
    end,
    pid = function()
      local name = vim.fn.input('Executable name (filter): ')
      return require("dap.utils").pick_process({ filter = name })
    end,
    cwd = '${workspaceFolder}'
  },
  {
    name = 'attach to gdbserver :1234',
    type = 'gdb',
    request = 'attach',
    target = 'localhost:1234',
    program = function()
      return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
    end,
    cwd = '${workspaceFolder}'
  }
}

dap.configurations.cpp = dap.configurations.c


vim.keymap.set('n', '<leader>db', dap.toggle_breakpoint, {desc = 'toggle break' })
vim.keymap.set('n', '<leader>dc', dap.continue, { desc = 'continue' })
vim.keymap.set('n', '<leader>dr', dap.repl.open, { desc = 'inspect' })
vim.keymap.set('n', '<leader>dk', dap.terminate, { desc = 'kill' })

vim.keymap.set('n', '<leader>dso', dap.step_over, { desc = 'step over' })
vim.keymap.set('n', '<leader>dsi', dap.step_into, { desc = 'step into' })
vim.keymap.set('n', '<leader>dsu', dap.step_out, { desc = 'step out' })
vim.keymap.set('n', '<leader>dl', dap.run_last, { desc = 'run last' })

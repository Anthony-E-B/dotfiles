
---- Global Configuration Variables ----

local M = {}

M.search_debounce_delay = 100 -- Debounce delay for searches with telescope (ms)

-- Themes used for <leader>thl and <leader>thd keymaps
M.dark_theme= 'kanagawa-wave' -- Default dark theme
M.light_theme = 'tokyonight-day' -- Default light theme

-- Avante
M.avante_load_event = "VeryLazy" ---@type string|nil
M.avante_mode = "agentic" ---@type "agentic"|"legacy"

-- NEOVIDE
NVIDE_REFRESH_RATE = 60

-- Tree-sitter
Languages = {
  'c',
  'c_sharp',
  'css',
  'csv',
  'go',
  'html',
  'javascript',
  'jsdoc',
  'json',
  'lua',
  'markdown',
  'php',
  'phpdoc',
  'python',
  'scss',
  'twig',
  'typescript',
  'vim',
  'vimdoc',
  'vue',
  'yaml',
}


-- Place overrides in an optional "local.lua" file
package.path = package.path .. ";" .. vim.fn.stdpath('config') .. '/?.lua'
pcall(require, 'local');

-- { "ada", "agda", "angular", "apex", "arduino", "asm", "astro", "authzed", "awk", "bash", "bass", "beancount", "bibtex", "bicep", "bitbake", "blade", "bp", "bpftrace", "brightscript", "c", "c3", "c_sha
-- rp", "cairo", "capnp", "chatito", "circom", "clojure", "cmake", "comment", "commonlisp", "cooklang", "corn", "cpon", "cpp", "css", "csv", "cuda", "cue", "cylc", "d", "dart", "desktop", "devicetree", "
-- dhall", "diff", "disassembly", "djot", "dockerfile", "dot", "doxygen", "dtd", "earthfile", "ebnf", "ecma", "editorconfig", "eds", "eex", "elixir", "elm", "elsa", "elvish", "embedded_template", "enforc
-- e", "erlang", "facility", "faust", "fennel", "fidl", "firrtl", "fish", "foam", "forth", "fortran", "fsh", "fsharp", "func", "gap", "gaptst", "gdshader", "git_config", "git_rebase", "gitattributes", "g
-- itcommit", "gitignore", "gleam", "glimmer", "glimmer_javascript", "glimmer_typescript", "glsl", "gn", "gnuplot", "go", "goctl", "godot_resource", "gomod", "gosum", "gotmpl", "gowork", "gpg", "graphql"
-- , "gren", "groovy", "groq", "gstlaunch", "hack", "hare", "haskell", "haskell_persistent", "hcl", "heex", "helm", "hjson", "hlsl", "hlsplaylist", "hocon", "hoon", "html", "html_tags", "htmldjango", "ht
-- tp", "hurl", "hyprlang", "idl", "idris", "ini", "ispc", "janet_simple", "java", "javadoc", "javascript", "jinja", "jinja_inline", "jq", "jsdoc", "json", "json5", "jsonnet", "jsx", "julia", "just", "kc
-- l", "kconfig", "kdl", "kitty", "kos", "kotlin", "koto", "kusto", "lalrpop", "latex", "ledger", "leo", "linkerscript", "liquid", "liquidsoap", "llvm", "lua", "luadoc", "luap", "luau", "m68k", "make", "
-- markdown", "markdown_inline", "matlab", "menhir", "mermaid", "meson", "mlir", "muttrc", "nasm", "nginx", "nickel", "nim", "nim_format_string", "ninja", "nix", "nqc", "nu", "objc", "objdump", "ocaml",
-- "ocaml_interface", "ocamllex", "odin", "pascal", "passwd", "pem", "perl", "php", "php_only", "phpdoc", "pioasm", "pkl", "po", "pod", "poe_filter", "pony", "powershell", "printf", "prisma", "problog",
-- "prolog", "promql", "properties", "proto", "prql", "psv", "pug", "puppet", "purescript", "pymanifest", "ql", "qmldir", "qmljs", "query", "r", "racket", "ralph", "rasi", "razor", "rbs", "re2c", "readli
-- ne", "regex", "rego", "requirements", "rescript", "rifleconf", "rnoweb", "robot", "robots_txt", "ron", "rst", "ruby", "runescript", "rust", "scala", "scfg", "scheme", "scss", "sflog", "slang", "slim",
--  "slint", "smali", "smithy", "snakemake", "snl", "solidity", "soql", "sosl", "sourcepawn", "sparql", "sproto", "sql", "squirrel", "ssh_config", "starlark", "strace", "styled", "supercollider", "superh
-- tml", "surface", "svelte", "sway", "swift", "sxhkdrc", "systemtap", "systemverilog", "t32", "tablegen", "tact", "tcl", "teal", "templ", "tera", "terraform", "textproto", "thrift", "tiger", "tlaplus",
-- "tmux", "todotxt", "toml", "tsv", "tsx", "turtle", "twig", "typescript", "typespec", "typoscript", "typst", "udev", "ungrammar", "unison", "usd", "uxntal", "v", "vala", "vhdl", "vhs", "vim", "vimdoc",
--  "vrl", "vue", "wgsl", "wgsl_bevy", "wing", "wxml", "xcompose", "xml", "xresources", "yaml", "yang", "yuck", "zathurarc", "zig" }

----------------------------------------

-- [[ Setting options ]]

-- Set <space> as the leader key
-- See `:help mapleader`
--  NOTE: Must happen before plugins are required (otherwise wrong leader will be used)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- Default tabstop/shiftwidth
vim.o.shiftwidth = 2
vim.o.tabstop = 2

vim.o.showmode = false

vim.o.scrolloff = 3
vim.o.conceallevel = 2

vim.o.cursorline = true;
vim.o.cursorcolumn = true;

vim.o.linespace = 1

vim.o.sessionoptions="blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"

-- Set highlight on search
vim.o.hlsearch = false

-- Make line numbers default
vim.wo.number = true
vim.wo.relativenumber = true

-- Enable mouse mode
vim.o.mouse = 'a'

vim.o.fileformat = "unix"

-- Sync clipboard between OS and Neovim.
--  Remove this option if you want your OS clipboard to remain independent.
--  See `:help 'clipboard'`
vim.o.clipboard = 'unnamedplus'

-- Enable break indent
vim.o.breakindent = true

-- Save undo history
vim.o.undofile = true

-- Case-insensitive searching UNLESS \C or capital in search
vim.o.ignorecase = true
vim.o.smartcase = true

-- Keep signcolumn on by default
vim.wo.signcolumn = 'yes'

-- Decrease update time
vim.o.updatetime = 750
vim.o.timeoutlen = 300

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
--
--  Notice listchars is set using `vim.opt` instead of `vim.o`.
--  It is very similar to `vim.o` but offers an interface for conveniently interacting with tables.
--   See `:help lua-options`
--   and `:help lua-guide-options`
vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }


-- Configure how new splits should be opened
vim.o.splitright = true
vim.o.splitbelow = true

-- Set completeopt to have a better completion experience
vim.o.completeopt = 'menuone,noselect'

vim.o.termguicolors = true

if vim.g.neovide then
  vim.o.guifont = "CaskaydiaCove NFM:h12"
  vim.g.neovide_theme = "bg_color";
  vim.opt.linespace = 0
  vim.g.neovide_scroll_animation_length = 0.15
  vim.g.neovide_hide_mouse_when_typing = true

  vim.g.neovide_show_border = false
  vim.g.neovide_no_idle = false
  vim.g.neovide_refresh_rate = NVIDE_REFRESH_RATE or 60
  vim.g.neovide_refresh_rate_idle = 1 -- 1FPS when idle
  vim.g.neovide_confirm_quit = false

  vim.g.neovide_remember_window_size = true
  vim.g.neovide_corner_preference = "round_small"

  vim.g.neovide_position_animation_length = 0.05

  vim.g.neovide_profiler = false

  -- vim.g.neovide_cursor_animation_length = 0.1
  -- vim.g.neovide_cursor_short_animation_length = 0.04
  vim.g.neovide_cursor_animation_length = 0
  vim.g.neovide_cursor_short_animation_length = 0
  vim.g.neovide_cursor_trail_size = 0
  vim.g.neovide_cursor_animate_in_insert_mode = false

  vim.g.neovide_cursor_unfocused_outline_width = 0.125

  vim.keymap.set('n', '<F11>', ":let g:neovide_fullscreen = !g:neovide_fullscreen<CR>", {})
end

-- Ouverture de fichiers binaires en mode xxd
vim.cmd([[
  augroup BinaryFileAutoCommand
    autocmd!
    autocmd BufReadPre,FileReadPre *.bin,*.exe,*.wasm silent execute 'set binary'
    autocmd BufReadPost,FileReadPost *.bin,*.exe,*.wasm if &binary | silent execute '%!xxd' | endif
    autocmd BufReadPost,FileReadPost *.bin,*.exe,*.wasm if &binary | set ft=xxd  | endif
    autocmd BufWritePre *.bin,*.exe,*.wasm if &binary | silent execute '%!xxd -r' | endif
    autocmd BufWritePost *.bin,*.exe,*.wasm if &binary | silent execute 'set nomod' | endif
  augroup END
]]);

--
-- PLUGINS
--

require('lazy').setup({
  -- Language-related
  {
    'nelsyeung/twig.vim',
    event = "VeryLazy"
  },

  {
    'akinsho/flutter-tools.nvim',
    dependencies = {
      'nvim-lua/plenary.nvim',
    },
    opts = {},
    ft = "dart",
  },

  -- Themes
  {
    'folke/tokyonight.nvim',
    lazy = false,
  },

  {
    'nyoom-engineering/oxocarbon.nvim',
    event = "VeryLazy",
  },

  {
    'rebelot/kanagawa.nvim',
    lazy = false,
    config = function()
      vim.cmd.colorscheme('kanagawa-wave')
    end,
  },

  -- Git related plugins
  {
    'tpope/vim-fugitive',
    event = "VeryLazy"
  },

  {
    -- (Adds git related signs to the gutter, as well as utilities for managing changes)
    'lewis6991/gitsigns.nvim',
    opts = {
      -- See `:help gitsigns.txt`
      signs = {
        add = { text = '+' },
        change = { text = '~' },
        delete = { text = '_' },
        topdelete = { text = '‾' },
        changedelete = { text = '~' },
      },
      on_attach = function(bufnr)
        vim.keymap.set('n', '<leader>gp', function() require('gitsigns').nav_hunk('prev') end, { buffer = bufnr, desc = '[G]o to [P]revious Hunk' })
        vim.keymap.set('n', '<leader>gn', function() require('gitsigns').nav_hunk('next') end, { buffer = bufnr, desc = '[G]o to [N]ext Hunk' })
        vim.keymap.set('n', '<leader>ph', require('gitsigns').preview_hunk, { buffer = bufnr, desc = '[P]review [H]unk' })
      end,
    },
    event = "VeryLazy",
  },

  -- AI
  {
    'zbirenbaum/copilot.lua',
    keys = {
      { '<leader>ce', '<Cmd>Copilot enable<CR>', desc = "[C]opilot [E]nable" },
      { '<leader>cd', '<Cmd>Copilot disable<CR>', desc = "[C]opilot [D]isable" },
    },
    cmd = "Copilot",
    config = function ()
      require('copilot').setup({
        suggestion = {
          auto_trigger = true,
          keymap = {
            accept = "<C-K>",
            dismiss = "<C-J>",
          },
        },
      });
    end
  },

  {
    "yetone/avante.nvim",
    build = vim.fn.has("win32") ~= 0
      and "powershell -ExecutionPolicy Bypass -File Build.ps1 -BuildFromSource false"
      or "make",
    event = M.avante_load_event,
    version = "v0.1.1",
    cmd = "Avante",
    ---@module 'avante'
    ---@type avante.Config
    keys = {
        {
            "<leader>a+",
            function()
                local tree_ext = require("avante.extensions.nvim_tree")
                tree_ext.add_file()
            end,
            desc = "Select file in NvimTree",
            ft = "NvimTree",
        },
        {
            "<leader>a-",
            function()
                local tree_ext = require("avante.extensions.nvim_tree")
                tree_ext.remove_file()
            end,
            desc = "Deselect file in NvimTree",
            ft = "NvimTree",
        },
    },
    opts = {
      instructions_file = "AGENTS.md",
      provider = "copilot",
      mode = M.avante_mode,
      disabled_tools = { "bash", "python" }, -- Disable specific tools
      behaviour = {
        auto_suggestions = false,
        enable_fastapply = true,
      },
      rag_service = { -- RAG Service configuration
        enabled = false, -- Enables the RAG service
        host_mount = os.getenv("HOME"), -- Host mount path for the rag service (Docker will mount this path)
        runner = "docker", -- Runner for the RAG service (can use docker or nix)
        llm = { -- Language Model (LLM) configuration for RAG service
          -- provider = "openai", -- LLM provider
          -- endpoint = "https://api.openai.com/v1", -- LLM API endpoint
          -- api_key = "OPENAI_API_KEY", -- Environment variable name for the LLM API key
          -- model = "gpt-4o-mini", -- LLM model name
          -- extra = nil, -- Additional configuration options for LLM
        },
        embed = { -- Embedding model configuration for RAG service
          provider = "openai", -- Embedding provider
          endpoint = "https://api.openai.com/v1", -- Embedding API endpoint
          api_key = "OPENAI_API_KEY", -- Environment variable name for the embedding API key
          model = "text-embedding-3-large", -- Embedding model name
          extra = nil, -- Additional configuration options for the embedding model
        },
        docker_extra_args = "", -- Extra arguments to pass to the docker command
      },
    },
    dependencies = {
      -- "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "zbirenbaum/copilot.lua",
      --- The below dependencies are optional,
      -- "nvim-mini/mini.pick", -- for file_selector provider mini.pick
      -- "nvim-telescope/telescope.nvim", -- for file_selector provider telescope
      -- "hrsh7th/nvim-cmp", -- autocompletion for avante commands and mentions
      -- "ibhagwan/fzf-lua", -- for file_selector provider fzf
      -- "stevearc/dressing.nvim", -- for input provider dressing
      "folke/snacks.nvim", -- for input provider snacks
      -- "nvim-tree/nvim-web-devicons", -- or echasnovski/mini.icons
      -- "zbirenbaum/copilot.lua", -- for providers='copilot'
    },
  },

  -- Other plugins 
  {
    'MeanderingProgrammer/render-markdown.nvim',
    dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' },
    ---@module 'render-markdown'
    ---@type render.md.UserConfig
    opts = {
      file_types = { "markdown", "Avante" },
    },
    ft = { "markdown", "Avante" },
    cmd = "RenderMarkdown"
  },
  {
    -- Set lualine as statusline
    'nvim-lualine/lualine.nvim',
    -- See `:help lualine.txt`
    opts = {
      options = {
        icons_enabled = false,
        theme = 'auto',
        component_separators = '|',
        section_separators = '',
      },
    },
    event = "VeryLazy"
  },
  {
    "rcarriga/nvim-notify",
    config = function ()
      vim.notify = require('notify') -- Override vim.notify
      require('notify').setup({
        stages = "static",
        timeout = 5000,
        render = "compact",
        fps = 1,
        merge_duplicates = true,
      })
      vim.keymap.set('n', '<leader>nc', function() require("notify").dismiss({ pending=true, silent=false }) end, { desc = "[N]otifications [C]lear" })
    end,
    lazy = false,
  },

  {
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
    },
    event = "VimEnter"
  },

  {
    'stevearc/dressing.nvim',
    event = "VeryLazy",
    opts = {}
  },

  -- Detect tabstop and shiftwidth automatically
  {
    'tpope/vim-sleuth',
    lazy = false
  },

  {
    'tpope/vim-surround',
    event = "VeryLazy"
  },

  {
    'nvim-tree/nvim-tree.lua',
    dependencies = {
      'nvim-tree/nvim-web-devicons'
    },
    keys = {
      { '<leader>fe', '<Cmd>NvimTreeFocus<CR>', desc = "[F]ile [E]xplorer" },
      { '<leader>ft', '<Cmd>NvimTreeToggle<CR>', desc = "[F]ile Explorer [T]oggle" },
      { '<leader>ff', '<Cmd>NvimTreeFindFile<CR>', desc = "[F]ind [F]ile" },
      { '<leader>fc', '<Cmd>NvimTreeClose<CR>', desc = "[F]ile Explorer [C]lose" },
    },
    cmd = "NvimTree",
    config = function (self, opts)
      require('nvim-tree').setup({
        actions = {
          open_file = {
            quit_on_open = true,
          },
          expand_all = {
            exclude = { ".git", "node_modules", "build", "vendor" }
          }
        },
        filesystem_watchers = {
          ignore_dirs = { ".git", "build", "node_modules", ".cache", "vendor", "var" },
          debounce_delay = 75,
        },
        filters = {
          git_ignored = false,
        },
        git = {
          enable = false,
          timeout = 50,
        },
        live_filter = {
          always_show_folders = false,
        },
        modified = {
          enable = true,
        },
        reload_on_bufenter = true,
        renderer = {
          add_trailing = true,
          icons = {
            show = {
              folder = false,
            },
          },
          indent_width = 1,
          indent_markers = {
            enable = true,
          },
          highlight_opened_files = "name",
          hidden_display = "all",
          group_empty = true,
          special_files = { 'Cargo.toml', 'Makefile', 'README.md', 'readme.md', '.gitignore', '.gitconfig', 'package.json', 'package-lock.json', 'go.mod' },
        },
        sort_by = "case_sensitive",
        view = {
          float = {
            enable = true,
            open_win_config = function ()
              local multiple_tabs = vim.fn.tabpagenr("$") > 1
              return {
                anchor = "NE",
                relative = "editor",
                border = "rounded",
                width = 40,
                height = math.max(
                  0,
                  vim.o.lines - (multiple_tabs and 5 or 4)
                ),
                row = multiple_tabs and 1 or 0,
                col=999
              }
            end
          },
          width = {
            min = 30,
            max = 60,
            padding = 1,
          },
          signcolumn = "auto",
        },
      });
    end
  },

  -- Lua
  {
    "folke/persistence.nvim",
    opts = {
      -- Session par CWD + branche git (équivalent git_use_branch_name = true)
      branch = true,
      -- persistence respecte vim.o.sessionoptions, déjà configuré plus haut
    },
    keys = {
      { '<leader>qs', function() require('persistence').load() end,                desc = 'Restore session for cwd' },
      { '<leader>ql', function() require('persistence').load({ last = true }) end, desc = 'Restore last session' },
      { '<leader>qd', function() require('persistence').stop() end,                desc = "Don't save current session" },
      { '<leader>qS', function() require('persistence').select() end,              desc = 'Select session to restore' },
    },
    init = function()
      -- Restauration automatique au démarrage - ne charge que si nvim a été lancé sans arguments et sans stdin
      local group = vim.api.nvim_create_augroup('persistence_autoload', { clear = true })
      vim.api.nvim_create_autocmd('StdinReadPre', {
        group = group,
        callback = function() vim.g.started_with_stdin = true end,
      })
      vim.api.nvim_create_autocmd('VimEnter', {
        group = group,
        nested = true,
        callback = function()
          if vim.fn.argc() == 0 and not vim.g.started_with_stdin then
            require('persistence').load()
          end
        end,
      })
    end,
    lazy = false,
  },

  -- NOTE: This is where your plugins related to LSP can be installed.
  --  The configuration is done below. Search for lspconfig to find it below.
  {
    'neovim/nvim-lspconfig',
    lazy = false,
    dependencies = {
      -- Automatically install LSPs to stdpath for neovim
      { 'mason-org/mason.nvim', opts = {} },
      { 'mason-org/mason-lspconfig.nvim', opts = { } },

      -- Useful status updates for LSP
      {
        'j-hui/fidget.nvim',
        opts = {
          notification = {
            window = {
              tabstop = 2,
              avoid = { "NvimTree" },
            }
          },
          progress = {
            suppress_on_insert = true,
            ignore_done_already = true,
            display = {
              render_limit = 2,
              done_ttl = 0,
            }
          },
        }
      },

      {
        'folke/lazydev.nvim',
        ft = "lua",
      },
    },
    config = function ()
      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('config-lsp-attach', { clear = true }),
        callback = function(event)
          local nmap = function(keys, func, desc, mode)
            mode = mode or 'n'
            vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
          end

          nmap('<leader>rn', vim.lsp.buf.rename, '[R]e[n]ame')
          nmap('<leader>ca', vim.lsp.buf.code_action, '[C]ode [A]ction')

          nmap('gd', require('telescope.builtin').lsp_definitions, '[G]oto [D]efinition')
          nmap('gr', require('telescope.builtin').lsp_references, '[G]oto [R]eferences')
          nmap('gI', vim.lsp.buf.implementation, '[G]oto [I]mplementation')
          nmap('<leader>D', vim.lsp.buf.type_definition, 'Type [D]efinition')

          nmap('<leader>ds', require('telescope.builtin').lsp_document_symbols, '[D]ocument [S]ymbols')
          nmap('<leader>ws', require('telescope.builtin').lsp_dynamic_workspace_symbols, '[W]orkspace [S]ymbols')

          -- See `:help K` for why this keymap
          nmap('K', vim.lsp.buf.hover, 'Hover Documentation')
          nmap('<C-k>', vim.lsp.buf.signature_help, 'Signature Documentation')

          -- Lesser used LSP functionality
          nmap('gD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')
          nmap('<leader>wa', vim.lsp.buf.add_workspace_folder, '[W]orkspace [A]dd Folder')
          nmap('<leader>wr', vim.lsp.buf.remove_workspace_folder, '[W]orkspace [R]emove Folder')
          nmap('<leader>wl', function()
            print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
          end, '[W]orkspace [L]ist Folders')

          local client = vim.lsp.get_client_by_id(event.data.client_id)
          if client and client:supports_method('textDocument/documentHighlight', event.buf) then
            local highlight_augroup = vim.api.nvim_create_augroup('kickstart-lsp-highlight', { clear = false })
            vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
              buffer = event.buf,
              group = highlight_augroup,
              callback = vim.lsp.buf.document_highlight,
            })

            vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
              buffer = event.buf,
              group = highlight_augroup,
              callback = vim.lsp.buf.clear_references,
            })

            vim.api.nvim_create_autocmd('LspDetach', {
              group = vim.api.nvim_create_augroup('kickstart-lsp-detach', { clear = true }),
              callback = function(event2)
                vim.lsp.buf.clear_references()
                vim.api.nvim_clear_autocmds { group = 'kickstart-lsp-highlight', buffer = event2.buf }
              end,
            })
          end
        end,
      })

      -- local capabilities = require('blink.cmp').get_lsp_capabilities()

      vim.lsp.config('vtsls', {
        filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" },
        settings = {
          vtsls = {
            tsserver = {
              globalPlugins = {
                {
                  name = "@vue/typescript-plugin",
                  location = vim.fn.stdpath("data") .. "/mason/packages/vue-language-server/node_modules/@vue/typescript-plugin",
                  languages = { "vue" },
                  configNamespace = "typescript",
                  enableForWorkspaceTypeScriptVersions = true,
                },
              },
            },
          },
        },
      })

      vim.lsp.config('lua_ls', {
        on_init = function(client)
          if client.workspace_folders then
            local path = client.workspace_folders[1].name
            if path ~= vim.fn.stdpath 'config' and (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc')) then return end
          end

          client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua, {
            runtime = {
              version = 'LuaJIT',
              path = { 'lua/?.lua', 'lua/?/init.lua' },
            },
            workspace = {
              checkThirdParty = false,
              -- NOTE: this is a lot slower and will cause issues when working on your own configuration.
              --  See https://github.com/neovim/nvim-lspconfig/issues/3189
              library = vim.api.nvim_get_runtime_file('', true),
            },
          })
        end,
        settings = {
          Lua = {},
        },
      })
      vim.lsp.enable({ 'lua_ls', 'vtsls' })
    end,
  },

  { -- Autocompletion
    'saghen/blink.cmp',
    event = 'VimEnter',
    version = '1.*',
    dependencies = {
      -- Snippet Engine
      {
        'L3MON4D3/LuaSnip',
        version = '2.*',
        build = (function()
          if vim.fn.has 'win32' == 1 or vim.fn.executable 'make' == 0 then return end
          return 'make install_jsregexp'
        end)(),
        dependencies = {
          -- {
          --   'rafamadriz/friendly-snippets',
          --   config = function()
          --     require('luasnip.loaders.from_vscode').lazy_load()
          --   end,
          -- },
        },
        opts = {},
      },
    },
    --- @module 'blink.cmp'
    --- @type blink.cmp.Config
    opts = {
      keymap = {
        -- NOTE: read `:help ins-completion`
        --
        -- <tab>/<s-tab>: move to right/left of your snippet expansion
        -- <c-space>: Open menu or open docs if already open
        -- <c-n>/<c-p> or <up>/<down>: Select next/previous item
        -- <c-e>: Hide menu
        -- <c-k>: Toggle signature help
        --
        -- NOTE: :h blink-cmp-config-keymap for defining your own keymap
        -- 'default' (recommended) = mappings similar to built-in completions
        preset = 'default',
        ['<C-k>'] = false,
      },
      appearance = {
        nerd_font_variant = 'mono',
      },
      completion = {
        documentation = { auto_show = false, auto_show_delay_ms = 500 },
      },
      sources = {
        default = { 'lsp', 'path', 'snippets' },
      },
      snippets = { preset = 'luasnip' },
      fuzzy = { implementation = 'lua' },
      -- Shows a signature help window while you type arguments for a function
      signature = { enabled = true },
    },
  },

  -- Useful plugin to show you pending keybinds.
  { 'folke/which-key.nvim', opts = {}, event = "VeryLazy" },

  'NMAC427/guess-indent.nvim',

  {
    -- Add indentation guides even on blank lines
    'lukas-reineke/indent-blankline.nvim',
    -- Enable `lukas-reineke/indent-blankline.nvim`
    -- See `:help indent_blankline.txt`
    main = "ibl",
    opts = {},
    event = "VeryLazy",
    config = function ()

      require('ibl').setup {
        indent = {
          char = '╎',
          -- char = '┆',
          highlight = "Comment",
        },
        exclude = {
          buftypes = { 'terminal' },
        },
        scope = {
          enabled = false,
        }
      }
    end,
  },

  -- Fuzzy Finder (files, lsp, etc)
  {
    'nvim-telescope/telescope.nvim',
    dependencies = {
      'nvim-lua/plenary.nvim',
    },
    opts = {
      extensions = {
      },
      defaults = {
        file_ignore_patterns = {
          "-lock.json$",
          "^node_modules",
          "^var$",
          "^vendor$",
          "^.cache$",
        },
      },
    }
  },

  {
    'nvim-treesitter/nvim-treesitter',
    branch = "main",
    build = ':TSUpdate',
    init = function ()
      require('nvim-treesitter').install(Languages)

      vim.api.nvim_create_autocmd('FileType', {
        pattern = Languages,
        callback = function()
          vim.treesitter.start()

          -- folds, provided by Neovim
          vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
          vim.wo.foldmethod = 'expr'
          vim.wo.foldlevel = 99

          -- indentation, provided by nvim-treesitter
          vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })
    end,
    lazy = false,
  },
}, {
  checker = {
    enabled = true,
    check_pinned = true,
  },
  defaults = {
    lazy = true,
  },
  install = {
    colorscheme = { M.dark_theme, M.light_theme, "industry" },
  },
  rocks = {
    enabled = false,
  },
})

vim.keymap.set('n', '<C-f>', '"fyiw<Cmd>:Telescope live_grep<CR>f', { desc = "Search for word under cursor globally" });

vim.keymap.set('n', '<leader>sthl', function() vim.cmd.colorscheme(M.light_theme) end, { desc = "[S]witch [T]heme : [L]ight"});
vim.keymap.set('n', '<leader>sthd', function() vim.opt.background="dark"; vim.cmd.colorscheme(M.dark_theme) end, { desc = "[S]witch [T]heme : [D]ark"});

-- [[ General Keymaps ]]

-- Créer une nouvelle ligne au-dessus et l'éditer directement
vim.keymap.set("i", "<C-j>", "<C-o>O", { noremap = true, silent = true })

-- Keymaps for better default experience
-- See `:help vim.keymap.set()`
-- vim.keymap.set({ 'n', 'v' }, '<Space>', '<Nop>', { silent = true })

-- Remap for dealing with word wrap
vim.keymap.set('n', 'k', "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
vim.keymap.set('n', 'j', "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })



-- [[ Highlight on yank ]]

local highlight_group = vim.api.nvim_create_augroup('YankHighlight', { clear = true })

vim.api.nvim_set_hl(0, 'YankHighlight', { bg = '#fbb418', fg = '#1e1e2e' })
vim.api.nvim_set_hl(0, 'YankHighlightPaste', { bg = '#32a852', fg = '#1e1e2e' })

vim.api.nvim_create_autocmd('TextYankPost', {
  callback = function()
    vim.hl.hl_op({
      timeout = 300,
      higroup="YankHighlight"
    })
  end,
  group = highlight_group,
  pattern = '*',
})
vim.api.nvim_create_autocmd('TextPutPost', {
  callback = function()
    vim.hl.hl_op({
      timeout = 200,
      higroup="YankHighlightPaste"
    })
  end,
  group = highlight_group,
  pattern = '*',
})

-- [[ Configure Telescope ]]
-- See `:help telescope` and `:help telescope.setup()`

-- Use fzf to search files and respect .gitignore rules
-- vim.env.FZF_DEFAULT_COMMAND = [=[rg --files --hidden --follow --glob "!.git/*" --glob "!.gitignore" 2>/dev/null || find * -path "*/\.*" -prune -o -type f -print -o -type l -print 2>/dev/null | sed s/^..//]=]
vim.fn.setenv("FZF_DEFAULT_COMMAND", "git ls-files --cached --others --exclude-standard | fzf")

-- Set the prefix command for fzf file search
vim.g.fzf_command_prefix = 'FzfFiles'

-- See `:help telescope.builtin`
vim.keymap.set('n', '<leader>?', require('telescope.builtin').oldfiles, { desc = '[?] Find recently opened files' })
vim.keymap.set('n', '<leader><space>', require('telescope.builtin').buffers, { desc = '[ ] Find existing buffers' })
vim.keymap.set('n', '<leader>/', function()
  -- You can pass additional configuration to telescope to change theme, layout, etc.
  require('telescope.builtin').current_buffer_fuzzy_find(require('telescope.themes').get_dropdown {
    winblend = 10,
    previewer = false,
  })
end, { desc = '[/] Fuzzily search in current buffer' })

local debounceTelescope = function(func)
  return function()
    func({ debounce=M.search_debounce_delay })
  end
end

vim.keymap.set('n', '<leader>gf', debounceTelescope(require('telescope.builtin').git_files), { desc = 'Search [G]it [F]iles' })
vim.keymap.set('n', '<leader>sf', debounceTelescope(require('telescope.builtin').find_files), { desc = '[S]earch [F]iles' })
vim.keymap.set('n', '<leader>sh', debounceTelescope(require('telescope.builtin').help_tags), { desc = '[S]earch [H]elp' })
vim.keymap.set('n', '<leader>sw', debounceTelescope(require('telescope.builtin').grep_string), { desc = '[S]earch current [W]ord' })
vim.keymap.set('n', '<leader>sg', debounceTelescope(require('telescope.builtin').live_grep), { desc = '[S]earch by [G]rep' })
vim.keymap.set('n', '<leader>sd', debounceTelescope(require('telescope.builtin').diagnostics), { desc = '[S]earch [D]iagnostics' })



-- [[ Configure Treesitter ]]
-- See `:help nvim-treesitter`

-- Diagnostic keymaps
vim.keymap.set('n', '[d', function() vim.diagnostic.jump({ count=-1, float=true }) end, { desc = 'Go to previous diagnostic message' })
vim.keymap.set('n', ']d', function() vim.diagnostic.jump({ count=1, float=true }) end, { desc = 'Go to next diagnostic message' })
vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = 'Open floating diagnostic message' })
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostics list' })

vim.diagnostic.config({
  signs = true,
  update_in_insert = false,
  severity_sort = true,
  float = { border = 'rounded', source = 'if_many' },
  underline = { severity = vim.diagnostic.severity.WARN },

  -- Can switch between these as you prefer
  virtual_text = true, -- Text shows up at the end of the line
  virtual_lines = false, -- Teest shows up underneath the line, with virtual lines
});

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et

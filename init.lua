-- =================================================================================================
-- YOUR_SECRET
-- =================================================================================================
vim.opt.rtp:prepend(vim.fn.stdpath("config"))
local secret_path = vim.fn.stdpath("config") .. "/lua/secret.lua"
if vim.fn.filereadable(secret_path) == 0 then
    vim.fn.mkdir(vim.fn.stdpath("config") .. "/lua", "p")
    vim.fn.writefile({ "-- Your secret configurations here" }, secret_path)
end
require("secret")

-- =================================================================================================
-- TABLE_OF_CONTENTS
-- =================================================================================================
-- NVIM_GVAR
-- NVIM_OPTIONS
-- NVIM_DIAGNOSTICS
-- NVIM_KEYMAPS
-- NVIM_AUTOCMDS
-- NVIM_PLUGIN_MANAGER
-- NVIM_PLUGINS
-- NVIM_LAZY_SETUP
-- NVIM_SCRIPTS
-- MY_NOTES

-- =================================================================================================
-- NVIM_GVAR
-- =================================================================================================
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.g.have_nerd_font = false
vim.g.fugitive_git_executable = "git"

-- =================================================================================================
-- NVIM_OPTIONS
-- =================================================================================================
vim.o.autoindent = true
vim.o.autoread = true
vim.o.background = "dark"
vim.o.backup = false
vim.o.belloff = "all"
vim.o.breakindent = true
vim.o.cmdheight = 2
vim.o.confirm = true
vim.o.cursorcolumn = true
vim.o.cursorline = true
vim.o.expandtab = true
vim.o.fileencoding = "utf-8"
vim.o.fileformat = "unix"
vim.o.foldenable = false
vim.o.grepformat = "%f:%l:%c:%m,%f:%l:%m"
vim.o.hlsearch = true
vim.o.ignorecase = true
vim.o.inccommand = "split"
vim.o.infercase = true
vim.o.iskeyword = "@,48-57,_,192-255,-"
vim.o.laststatus = 2
vim.o.list = true
vim.o.modeline = true
vim.o.modelines = 5
vim.o.mouse = "a"
vim.o.number = true
vim.o.pumheight = 50
vim.o.scrolloff = 10
vim.o.shiftwidth = 4
vim.o.shortmess = "flnxtocTO"
vim.o.showmode = false
vim.o.signcolumn = "yes"
vim.o.smartcase = true
vim.o.smarttab = true
vim.o.softtabstop = 4
vim.o.splitbelow = true
vim.o.splitright = true
vim.o.swapfile = false
vim.o.tabstop = 4
vim.o.termguicolors = true
vim.o.textwidth = 80
vim.o.timeoutlen = 500
vim.o.undofile = true
vim.o.updatetime = 250
vim.o.wildcharm = vim.fn.char2nr("\t")
vim.o.wildignorecase = true
vim.o.wildoptions = "pum"
vim.o.wrap = false
vim.o.writebackup = false
vim.opt.colorcolumn = { "81", "101", "121" }
vim.opt.complete = { ".", "w", "b", "u", "t" }
vim.opt.completeopt = { "menuone", "noselect", "popup" }
vim.opt.fillchars:append({ eob = " " })
vim.opt.formatoptions:append("mB")
vim.opt.listchars = {
    tab = "» ",
    trail = "·",
    nbsp = "␣",
}
vim.opt.path:append("**")
vim.opt.sessionoptions:append({ "tabpages", "globals" })
vim.schedule(function()
    vim.o.clipboard = "unnamedplus"
end)

if vim.fn.has("gui_running") == 1 or vim.g.neovide then
    if vim.fn.has("win32") == 1 or vim.fn.has("win64") == 1 then
        vim.o.guifont = "Agave Nerd Font:h10"
    else
        vim.o.guifont = "Agave Nerd Font:h16"
    end
    if vim.fn.exists("+guioptions") == 1 then
        vim.opt.guioptions:append("k")
        vim.opt.guioptions:remove("L")
        vim.opt.guioptions:remove("T")
        vim.opt.guioptions:remove("e")
        vim.opt.guioptions:remove("m")
        vim.opt.guioptions:remove("r")
    end
    vim.o.columns = 107
    vim.o.lines = 25
    vim.opt.linespace = 1
    vim.g.neovide_cursor_animate_command_line = true
    vim.g.neovide_cursor_vfx_mode = "railgun"
end

if vim.fn.has("win32") == 1 or vim.fn.has("win64") == 1 then
    vim.o.undodir = vim.fn.expand("$HOME/vimfiles/undo/")
    vim.o.shadafile = vim.fn.expand("$HOME/vimfiles/main.shada")

    if vim.fn.executable("pwsh") == 1 or vim.fn.executable("powershell") == 1 then
        local pwsh = vim.fn.executable("pwsh") == 1 and "pwsh" or "powershell"
        vim.o.shell = pwsh
        vim.o.shellcmdflag = "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command "
            .. "[Console]::InputEncoding=[Console]::OutputEncoding"
            .. "=[System.Text.Encoding]::UTF8;"
        vim.o.shellquote = ""
        vim.o.shellxquote = ""
        vim.o.shellpipe = "| Out-File -Encoding UTF8 %s"
        vim.o.shellredir = "| Out-File -Encoding UTF8 %s"
    else
        vim.o.shell = "cmd.exe"
        vim.o.shellcmdflag = "/s /c"
        vim.o.shellquote = ""
        vim.o.shellxquote = '"'
    end
else
    vim.o.undodir = vim.fn.expand("$HOME/.vim/undo/")
    vim.o.shadafile = vim.fn.expand("$HOME/.vim/main.shada")
end

-- =================================================================================================
-- NVIM_DIAGNOSTICS
-- =================================================================================================
-- See :help vim.diagnostic.Opts
vim.diagnostic.config({
    update_in_insert = false,
    severity_sort = true,
    float = {
        border = "rounded",
        source = "if_many",
    },
    underline = {
        severity = {
            min = vim.diagnostic.severity.WARN,
        },
    },
    -- Can switch between these as you prefer
    virtual_text = true, -- Text shows up at the end of the line
    virtual_lines = false, -- Text shows up underneath the line, with virtual lines
})

-- =================================================================================================
-- NVIM_KEYMAPS
-- =================================================================================================
-- Basic mappings
vim.keymap.set("i", "fd", "<Esc>", {
    desc = "Exit insert mode",
})
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", {
    desc = "Clear search highlights",
})
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", {
    desc = "Move focus to left window",
})
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", {
    desc = "Move focus to right window",
})
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", {
    desc = "Move focus to lower window",
})
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", {
    desc = "Move focus to upper window",
})
vim.keymap.set("n", "<C-s>", ":w<CR>", {
    silent = true,
    desc = "Save file",
})

-- Config editing
vim.keymap.set("n", "<leader>vim", ":vs $MYVIMRC<CR>", {
    silent = true,
    desc = "Open init.lua in split",
})

-- Navigation & Search
local has_telescope, _ = pcall(require, "telescope")
if not has_telescope then
    vim.keymap.set("n", "<C-p>", ":find *", {
        desc = "Find files (fallback)",
    })
end
vim.keymap.set("n", "<leader>gd", "<C-]>", {
    desc = "Jump tag",
})
vim.keymap.set("n", "<leader>Gd", function()
    local url = vim.fn.expand("<cWORD>")
    -- Extract URL from markdown link: [text](url)
    local md_link = url:match("%((https?://[^)]+)%)")
    if md_link then
        url = md_link
    end
    if url and url:match("^https?://") then
        vim.ui.open(url)
    else
        vim.notify("No URL found under cursor", vim.log.levels.WARN)
    end
end, {
    desc = "Open URL in browser",
})

vim.keymap.set("n", "*", "*zz", {
    desc = (vim.fn.has("win32") == 1 or vim.fn.has("win64") == 1) and "Windows refine search"
        or "macOS refine search",
})
vim.keymap.set("n", "j", "gj", {
    desc = "Move down (display line)",
})
vim.keymap.set("n", "k", "gk", {
    desc = "Move up (display line)",
})
vim.keymap.set("n", "<F2>", ":%s/\\C\\<<C-r><C-w>\\>/<C-r><C-w>/g<Left><Left>", {
    desc = "Search and replace word under cursor",
})

-- Line movement
vim.keymap.set("n", "<M-Down>", ":m .+1<CR>==", {
    desc = "Move line down",
})
vim.keymap.set("n", "<M-Up>", ":m .-2<CR>==", {
    desc = "Move line up",
})
-- vim.keymap.set("n", "<M-j>", ":m .+1<CR>==", {
--     silent = true,
--     desc = "Move line down",
-- })
-- vim.keymap.set("n", "<M-k>", ":m .-2<CR>==", {
--     silent = true,
--     desc = "Move line up",
-- })

-- Window & Tab management
vim.keymap.set("n", "+", ":vertical resize +2<CR>", {
    silent = true,
    desc = "Increase window width",
})
vim.keymap.set("n", "_", ":vertical resize -2<CR>", {
    silent = true,
    desc = "Decrease window width",
})
vim.keymap.set("n", "<C-M-PageDown>", ":tabmove +1<CR>", {
    silent = true,
    desc = "Move tab right",
})
vim.keymap.set("n", "<C-M-PageUp>", ":tabmove -1<CR>", {
    silent = true,
    desc = "Move tab left",
})
vim.keymap.set("n", "<C-S-Tab>", "gT", {
    silent = true,
    desc = "Previous tab",
})
vim.keymap.set("n", "<C-t>", ":tabnew<CR>", {
    silent = true,
    desc = "New tab",
})
vim.keymap.set("n", "<C-Tab>", "gt", {
    silent = true,
    desc = "Next tab",
})
vim.keymap.set("n", "<C-q>", ":q<CR>", {
    silent = true,
    desc = "Close window",
})
vim.keymap.set("n", "<leader><C-q>", ":tabclose<CR>", {
    silent = true,
    desc = "Close tab",
})
vim.keymap.set("n", "<C-w>i", "gt", {
    silent = true,
    desc = "Next tab",
})
vim.keymap.set("n", "<C-w>u", "gT", {
    silent = true,
    desc = "Previous tab",
})
vim.keymap.set("n", "<End>", "gt", {
    silent = true,
    desc = "Next tab",
})
vim.keymap.set("n", "<Home>", "gT", {
    silent = true,
    desc = "Previous tab",
})

-- Utilities
vim.keymap.set("n", "<leader>clr", ":%bd<bar>e #<bar>normal `<CR>", {
    silent = true,
    desc = "Clear all buffers but current",
})
-- vim.keymap.set("n", "<leader>lh", ":noh<CR>", {
--     silent = true,
--     desc = "Clear highlights",
-- })
vim.keymap.set("n", "<leader>da", function()
    local date = os.date("%Y-%m-%d-%w")
    vim.api.nvim_put({ date }, "c", true, true)
end, { desc = "Insert current date at cursor" })
vim.keymap.set("c", "<C-t>", function()
    local date = os.date("%Y%m%d-%w-%H%M%S")
    vim.api.nvim_feedkeys(date, "n", false)
end, { desc = "Insert date time (YYYYMMDD-E-HHMMSS) at cmdline cursor" })
-- vim.keymap.set("n", "<leader>tm", "<cmd>vs|term<CR>", {
--     silent = true,
--     desc = "Open terminal in split",
-- })
vim.keymap.set("n", "K", "i<CR><Esc>", {
    desc = "Insert newline at cursor",
})
vim.keymap.set("n", "O", "O<Space><BS><Esc>", {
    desc = "Insert empty line above",
})
vim.keymap.set("n", "o", "o<Space><BS><Esc>", {
    desc = "Insert empty line below",
})
vim.keymap.set("n", "go", '"0yi):!start <C-r>0<CR>', {
    desc = "Open link under cursor (Windows)",
})

-- Copy file path
vim.keymap.set("n", "<leader>yf", ":let @+ = expand('%:p')<CR>", {
    desc = "Copy file full path to system clipboard",
})
-- Copy file name with extension
vim.keymap.set("n", "<leader>ye", ":let @+ = expand('%:t')<CR>", {
    desc = "Copy file name with extension to system clipboard",
})
-- Copy file name without extension
vim.keymap.set("n", "<leader>yn", ":let @+ = expand('%:t:r')<CR>", {
    desc = "Copy file name without extension to system clipboard",
})

-- Date insert
vim.keymap.set("ia", "xdt", function()
    return os.date("%Y-%m-%d-%u")
end, { expr = true, desc = "Insert current date with -5 suffix" })

-- Git
vim.keymap.set("n", "<leader>sync", function()
    vim.cmd("wa")
    local function chain(cmds, on_done)
        local i = 0
        local function next_cmd()
            i = i + 1
            if i > #cmds then
                on_done()
                return
            end
            vim.fn.jobstart(cmds[i], {
                on_exit = function(_, code)
                    vim.schedule(function()
                        if code == 0 then
                            next_cmd()
                        else
                            vim.notify(
                                "Git '" .. cmds[i][2] .. "' failed (exit: " .. code .. ")",
                                vim.log.levels.ERROR
                            )
                        end
                    end)
                end,
            })
        end
        next_cmd()
    end
    chain({
        { "git", "pull" },
        { "git", "add", "." },
        { "git", "commit", "-m", "update by vim" },
        { "git", "push" },
        { "git", "fetch" },
    }, function()
        -- vim.cmd("!git log --oneline --graph --all --decorate")
        vim.notify("Git sync done", vim.log.levels.INFO)
    end)
end, {
    silent = true,
    desc = "Git sync & log",
})

-- Paste
vim.keymap.set("i", "<C-v>", "<C-r>*", {
    desc = "Paste from clipboard",
})
vim.keymap.set("c", "<C-v>", "<C-r>*", {
    desc = "Paste from clipboard",
})

-- Normal & Visual
vim.keymap.set({ "n", "v" }, "<C-d>", "<C-d>zz", {
    silent = true,
    desc = "Scroll down and center",
})
vim.keymap.set({ "n", "v" }, "<C-u>", "<C-u>zz", {
    silent = true,
    desc = "Scroll up and center",
})
vim.keymap.set({ "n", "v" }, "<C-f>", "<C-u>zz", {
    silent = true,
    desc = "Scroll up and center",
})

-- Normal, Visual, Operator-pending
vim.keymap.set({ "n", "v", "o" }, "H", "g^", {
    desc = "Move to start of line",
})
vim.keymap.set({ "n", "v", "o" }, "L", "g_", {
    desc = "Move to end of line",
})

-- Visual mode
vim.keymap.set("v", "/", '"-y/<C-r>-<CR>N', {
    desc = "Search for selection",
})
vim.keymap.set("v", "<C-j>", ":m '><+1<CR>gv=gv", {
    desc = "Move selection down",
})
vim.keymap.set("v", "<C-k>", ":m '<-2<CR>gv=gv", {
    desc = "Move selection up",
})
vim.keymap.set("v", "<F2>", '"-y:%s/<C-r>-\\C/<C-r>-/g<Left><Left>', {
    desc = "Replace selection",
})
vim.keymap.set("v", "<M-Down>", ":m '><+1<CR>gv=gv", {
    desc = "Move selection down",
})
vim.keymap.set("v", "<M-Up>", ":m '<-2<CR>gv=gv", {
    desc = "Move selection up",
})
vim.keymap.set("v", "<M-j>", ":m '><+1<CR>gv=gv", {
    silent = true,
    desc = "Move selection down",
})
vim.keymap.set("v", "<M-k>", ":m '<-2<CR>gv=gv", {
    silent = true,
    desc = "Move selection up",
})
vim.keymap.set("v", "<leader>ss", ":sort<CR>", {
    desc = "Sort selection",
})
vim.keymap.set("v", "<leader>Ss", ":sort!<CR>", {
    desc = "Sort selection reverse",
})
vim.keymap.set("v", "<C-b>", '"-di**<C-r>-**<Esc>', {
    silent = true,
    desc = "Surround with bold",
})
vim.keymap.set("v", "y", "ygv<Esc>", {
    desc = "Yank and keep position",
})

-- Select mode
vim.keymap.set("x", "p", "P", {
    desc = "Paste without overwriting register",
})
vim.keymap.set("x", "<CR>", "Jgq", {
    desc = "Built-in format selected lines",
})

-- Terminal mode
vim.keymap.set("t", "fd", [[<C-\><C-n>]], {
    desc = "Exit terminal mode",
})
-- vim.keymap.set("t", "<CR>", [[<CR><C-\><C-n>]], {
--     desc = "Enter then exit terminal mode",
-- })
vim.keymap.set("t", "<C-v>", [[<C-\><C-n>pa]], {
    desc = "Paste and re-enter terminal mode",
})
vim.keymap.set("t", "<S-Enter>", [[<C-v><Enter>]], {
    buffer = true,
    desc = "Send Enter",
})

-- Diagnostic keymaps
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, {
    desc = "Open diagnostic [Q]uickfix list",
})

-- Exit terminal mode with double Esc
-- vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", {
--     desc = "Exit terminal mode",
-- })

-- Copy location(s) — works in normal and (line) visual mode
vim.keymap.set({ "n", "x" }, "<leader>ac", function()
    local path = vim.fn.expand("%:.") -- path relative to cwd
    if path == "" then
        path = "[No Name]"
    end
    local mode = vim.fn.mode()
    local pos
    if mode == "v" or mode == "V" or mode == "\22" then
        local l1 = vim.fn.line("v") -- anchor of selection
        local l2 = vim.fn.line(".") -- cursor / other end
        if l1 > l2 then
            l1, l2 = l2, l1
        end
        if l1 == l2 then
            pos = ":" .. l1
        else
            pos = ":" .. l1 .. "-" .. l2
        end
    else
        pos = ":" .. vim.fn.line(".")
    end
    local text = "@" .. path .. " " .. pos .. " "
    vim.fn.setreg("+", text)
    vim.notify("Copied: " .. text)
    -- Leave visual mode
    if mode == "v" or mode == "V" or mode == "\22" then
        vim.api.nvim_feedkeys(
            vim.api.nvim_replace_termcodes("<Esc>", true, false, true),
            "n",
            false
        )
    end
end, { desc = "Copy relative path + line(s)" })

-- =================================================================================================
-- NVIM_AUTOCMDS
-- =================================================================================================
local binary_group = vim.api.nvim_create_augroup("Binary", {
    clear = true,
})

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
    pattern = { "*.capl", "*.can" },
    command = "set filetype=c",
})

vim.api.nvim_create_autocmd("BufReadPre", {
    group = binary_group,
    pattern = "*.bin",
    command = "set binary",
})

vim.api.nvim_create_autocmd("BufReadPost", {
    group = binary_group,
    pattern = "*.bin",
    callback = function()
        if vim.bo.binary then
            vim.cmd("silent %!xxd -c 32")
            vim.bo.filetype = "xxd"
            vim.cmd("redraw")
        end
    end,
})

vim.api.nvim_create_autocmd("BufWritePre", {
    group = binary_group,
    pattern = "*.bin",
    callback = function()
        if vim.bo.binary then
            vim.b.xxd_view = vim.fn.winsaveview()
            vim.cmd("silent %!xxd -r -c 32")
        end
    end,
})

vim.api.nvim_create_autocmd("BufWritePost", {
    group = binary_group,
    pattern = "*.bin",
    callback = function()
        if vim.bo.binary then
            vim.cmd("silent %!xxd -c 32")
            vim.bo.modified = false
            vim.fn.winrestview(vim.b.xxd_view)
            vim.cmd("redraw")
        end
    end,
})

local highlight_yank_group = vim.api.nvim_create_augroup("highlight_yank", {
    clear = true,
})

vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Highlight when yanking (copying) text",
    group = highlight_yank_group,
    callback = function()
        vim.hl.on_yank()
    end,
})

local group_gitcommit = vim.api.nvim_create_augroup("RkGitCommit", {
    clear = true,
})

-- Disable undo for git commit messages BEFORE reading the buffer
-- to prevent "E824: Incompatible undo file"
vim.api.nvim_create_autocmd({ "BufReadPre", "BufNewFile" }, {
    group = group_gitcommit,
    pattern = { "COMMIT_EDITMSG", "MERGE_MSG", "TAG_EDITMSG", "NOTES_EDITMSG" },
    callback = function(args)
        -- Use silent! to suppress the E824 error if it triggers during the setlocal
        vim.cmd("silent! setlocal noundofile")
        -- Proactively delete the undo file if it exists to clear the conflict
        local undofile = vim.fn.undofile(args.file)
        if vim.fn.filereadable(undofile) == 1 then
            vim.fn.delete(undofile)
        end
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    group = group_gitcommit,
    pattern = "gitcommit",
    callback = function()
        -- setlocal textwidth=100
        vim.opt_local.textwidth = 80
        vim.cmd("silent! setlocal noundofile")

        -- nnoremap <silent><buffer> <leader>f :PanguAll<CR>
        vim.keymap.set("n", "<leader>fof", ":PanguAll<CR>", {
            silent = true,
            buffer = true,
            desc = "GitCommit: PanguAll",
        })

        vim.keymap.set("n", "<C-q>", function()
            local bufnr = vim.api.nvim_get_current_buf()
            local should_open_gitgraph = not vim.bo[bufnr].readonly
            vim.cmd("q")
            if should_open_gitgraph then
                vim.defer_fn(function()
                    vim.cmd("RkGitGraph")
                end, 200)
            end
        end, {
            silent = true,
            buffer = true,
            desc = "GitCommit: Close and show GitGraph",
        })
    end,
})

local group_gitgraph = vim.api.nvim_create_augroup("RkGitGraph", {
    clear = true,
})
vim.api.nvim_create_autocmd("FileType", {
    group = group_gitgraph,
    pattern = "gitgraph",
    callback = function()
        -- setlocal iskeyword+=- iskeyword+=/
        vim.opt_local.iskeyword:append("-")
        vim.opt_local.iskeyword:append("/")
        vim.opt_local.iskeyword:append(".")

        -- nnoremap <silent><buffer> gl f)b
        vim.keymap.set("n", "gl", "f)b", {
            silent = true,
            buffer = true,
            desc = "Git: Jump to closing paren and back to beginning of word",
        })
    end,
})

-- Auto-refresh the Git workspace (fugitive + gitgraph) every 5s while the
-- current tab contains a fugitive buffer. Each tick only queues background
-- work (refs/status probe + fetch) on the libuv threadpool; the synchronous
-- redraws run only when a probed signature actually changes, so the UI stays
-- smooth.
local git_refresh_group =
    vim.api.nvim_create_augroup("RkGitRefresh", { clear = true })
local git_refresh_timer = nil -- timer id, nil means stopped
local GIT_REFRESH_MS = 5 * 1000
local git_fetch_running = false
local probe_busy = false
local probe_pending_cwd = nil

local refs_sig = {}
local status_sig = {}

local function is_ft(buf, ft)
    return vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].filetype == ft
end

local function is_fugitive(buf)
    return is_ft(buf, "fugitive")
        or (
            vim.api.nvim_buf_is_valid(buf)
            and vim.api.nvim_buf_get_name(buf):match("^fugitive://") ~= nil
        )
end

-- Run fn with win focused, then restore the original window (autocmds fired by
-- fugitive may switch windows themselves, so always restore if still valid).
local function with_win(win, fn)
    if not vim.api.nvim_win_is_valid(win) then
        return
    end
    local saved = vim.api.nvim_get_current_win()
    vim.api.nvim_set_current_win(win)
    pcall(fn)
    if vim.api.nvim_win_is_valid(saved) then
        vim.api.nvim_set_current_win(saved)
    end
end

local function stop_git_refresh_timer()
    if git_refresh_timer ~= nil then
        pcall(vim.fn.timer_stop, git_refresh_timer)
        git_refresh_timer = nil
    end
end

local function get_git_cmd_parts()
    local ok, gg = pcall(require, "gitgraph")
    local git_cmd = (ok and gg.config and gg.config.git_cmd) or "git"
    return vim.split(git_cmd, "%s+", { trimempty = true })
end

local function restore_win_view(win, view)
    local buf = vim.api.nvim_win_get_buf(win)
    if vim.api.nvim_buf_is_valid(buf) then
        local lc = vim.api.nvim_buf_line_count(buf)
        if view.lnum > lc then
            view.lnum = lc
        end
    end
    pcall(vim.fn.winrestview, view)
end

local function tab_has_fugitive(tab)
    tab = tab or vim.api.nvim_get_current_tabpage()
    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(tab)) do
        if is_fugitive(vim.api.nvim_win_get_buf(win)) then
            return true
        end
    end
    return false
end

-- Reload fugitive buffers. Prefer BufReadStatus: it refreshes the status
-- buffer without firing User FugitiveChanged (which would make rookie_git
-- synchronously redraw every gitgraph buffer).
local function reload_fugitive_windows()
    local tab = vim.api.nvim_get_current_tabpage()
    local reloaded = false
    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(tab)) do
        if is_fugitive(vim.api.nvim_win_get_buf(win)) then
            reloaded = true
            with_win(win, function()
                local view = vim.fn.winsaveview()
                local ok = false
                if
                    vim.b.fugitive_type == "index"
                    and vim.fn.exists("*fugitive#BufReadStatus") == 1
                then
                    ok = pcall(vim.fn["fugitive#BufReadStatus"], 0)
                end
                if not ok and vim.fn.exists("*fugitive#ReloadStatus") == 1 then
                    ok = pcall(vim.fn["fugitive#ReloadStatus"])
                end
                if not ok then
                    pcall(vim.cmd, "silent edit")
                end
                restore_win_view(win, view)
            end)
        end
    end
    return reloaded
end

local function redraw_gitgraph_windows()
    local tab = vim.api.nvim_get_current_tabpage()
    local redrawn = false
    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(tab)) do
        if is_ft(vim.api.nvim_win_get_buf(win), "gitgraph") then
            redrawn = true
            with_win(win, function()
                local view = vim.fn.winsaveview()
                local ok = pcall(
                    require("gitgraph").draw,
                    {},
                    { all = true, max_count = 5000 }
                )
                if ok then
                    local b = vim.api.nvim_win_get_buf(win)
                    if vim.api.nvim_buf_is_valid(b) then
                        vim.bo[b].modified = false
                    end
                    restore_win_view(win, view)
                end
            end)
        end
    end
    return redrawn
end

-- Worker-thread bodies: they run in a separate Lua state (no upvalues), so
-- all inputs/outputs are plain strings. Creating a process (jobstart/vim.system)
-- on the Windows main thread costs ~30-40ms; io.popen inside the libuv
-- threadpool keeps that completely off the UI thread.
local function git_probe_worker(payload)
    local nl = payload:find("\n", 1, true) or 0
    local function run(cmd)
        local h = io.popen(cmd)
        if not h then
            return ""
        end
        local out = h:read("*a") or ""
        h:close()
        return out
    end
    local refs = run(payload:sub(1, nl - 1))
    local status = run(payload:sub(nl + 1))
    return tostring(#refs) .. "\n" .. refs .. status
end

local function git_fetch_worker(cmd)
    local h = io.popen(cmd)
    if h then
        h:read("*a")
        h:close()
    end
    return ""
end

local function git_shell_prefix(cwd)
    local parts = get_git_cmd_parts()
    for i, p in ipairs(parts) do
        if p:match('[%s"]') then
            parts[i] = '"' .. p:gsub('"', '\\"') .. '"'
        end
    end
    table.insert(parts, "-C")
    if cwd:match('[%s"]') then
        cwd = '"' .. cwd:gsub('"', '\\"') .. '"'
    end
    table.insert(parts, cwd)
    return table.concat(parts, " ")
end

local function handle_probe_result(result, cwd)
    if type(result) ~= "string" or not tab_has_fugitive() then
        return
    end
    local nl = result:find("\n", 1, true)
    if not nl then
        return
    end
    local len = tonumber(result:sub(1, nl - 1)) or 0
    local refs = result:sub(nl + 1, nl + len)
    local status = result:sub(nl + len + 1)
    local updated = false
    if refs_sig[cwd] ~= refs then
        refs_sig[cwd] = refs
        if redraw_gitgraph_windows() then
            updated = true
        end
    end
    if status_sig[cwd] ~= status then
        status_sig[cwd] = status
        if reload_fugitive_windows() then
            updated = true
        end
    end
    if updated then
        vim.cmd("redraw")
    end
end

local request_probe -- forward declaration

local function start_probe(cwd)
    local prefix = git_shell_prefix(cwd)
    local payload = prefix
        .. " show-ref --head\n"
        .. prefix
        .. " --no-optional-locks status --porcelain=v2 --branch --untracked-files=all"
    local ok = pcall(function()
        local work = vim.uv.new_work(git_probe_worker, function(result)
            vim.schedule(function()
                probe_busy = false
                handle_probe_result(result, cwd)
                if probe_pending_cwd ~= nil then
                    local next_cwd = probe_pending_cwd
                    probe_pending_cwd = nil
                    request_probe(next_cwd)
                end
            end)
        end)
        work:queue(payload)
    end)
    if not ok and probe_busy then
        probe_busy = false
    end
end

request_probe = function(cwd)
    if probe_busy then
        probe_pending_cwd = cwd
        return
    end
    probe_busy = true
    start_probe(cwd)
end

local function request_fetch(cwd)
    if git_fetch_running then
        return
    end
    git_fetch_running = true
    local cmd = git_shell_prefix(cwd) .. " fetch --quiet"
    local ok = pcall(function()
        local work = vim.uv.new_work(git_fetch_worker, function()
            vim.schedule(function()
                git_fetch_running = false
                -- Probe immediately so new refs show up without waiting a tick.
                request_probe(cwd)
            end)
        end)
        work:queue(cmd)
    end)
    if not ok and git_fetch_running then
        git_fetch_running = false
    end
end

local function git_refresh_tick()
    vim.schedule(function()
        local tab = vim.api.nvim_get_current_tabpage()
        if not tab_has_fugitive(tab) then
            stop_git_refresh_timer()
            return
        end
        local cwd = vim.fn.getcwd()
        request_fetch(cwd)
        request_probe(cwd)
    end)
end

local function sync_git_refresh_timer()
    if tab_has_fugitive() then
        if git_refresh_timer == nil then
            git_refresh_timer =
                vim.fn.timer_start(GIT_REFRESH_MS, git_refresh_tick, {
                    ["repeat"] = -1,
                })
        end
    else
        stop_git_refresh_timer()
    end
end

vim.api.nvim_create_autocmd({ "BufEnter", "WinEnter", "TabEnter" }, {
    group = git_refresh_group,
    callback = sync_git_refresh_timer,
})

-- C/C++ Indentation
local group_c = vim.api.nvim_create_augroup("RkC", {
    clear = true,
})
vim.api.nvim_create_autocmd("FileType", {
    group = group_c,
    pattern = { "c", "cpp" },
    callback = function()
        vim.opt_local.iskeyword:remove("-")
        vim.opt_local.tabstop = 4
        vim.opt_local.shiftwidth = 4
        vim.opt_local.expandtab = true
        vim.opt_local.cindent = true -- Explicitly use standard C indentation
        vim.opt_local.indentexpr = "" -- Disable Treesitter's indent engine for C
        vim.opt_local.textwidth = 80
    end,
})

local group_markdown = vim.api.nvim_create_augroup("RkMarkdown", {
    clear = true,
})
vim.api.nvim_create_autocmd("FileType", {
    group = group_markdown,
    pattern = "markdown",
    callback = function(args)
        vim.opt_local.wrap = false
        -- cursorcolumn + Treesitter highlighting on wide markdown tables
        -- makes every cursor move redraw the whole visible column; keep
        -- legacy syntax (from vim-polyglot) for markdown instead.
        vim.opt_local.cursorcolumn = false
        vim.bo[args.buf].indentexpr = ""
        vim.treesitter.stop(args.buf)
        vim.cmd([[highlight! link @text.emphasis.markdown_inline Normal]])
        vim.cmd([[highlight! link @markup.italic.markdown_inline Normal]])

        -- Runtime syntax/html.vim defines htmlTag with start=+<[^/]+, so prose
        -- like "<= 20ms" opens an unclosed htmlTag that highlights the rest of
        -- the file as Function (blue). Restrict htmlTag to actual tag names
        -- starting with an ASCII letter. Register the Syntax autocmd from
        -- FileType so it runs after synload.vim's s:SynSet().
        local md_syn_group =
            vim.api.nvim_create_augroup("RkMarkdownSyntax_" .. args.buf, { clear = true })
        vim.api.nvim_create_autocmd("Syntax", {
            group = md_syn_group,
            buffer = args.buf,
            callback = function()
                if vim.bo[args.buf].filetype ~= "markdown" then
                    return
                end
                if vim.fn.hlexists("htmlTag") == 1 then
                    vim.cmd([[
                        syntax clear htmlTag
                        syntax region htmlTag start=+<[a-zA-Z]+ end=+>+ fold contains=htmlTagN,htmlString,htmlArg,htmlValue,htmlTagError,htmlEvent,htmlCssDefinition,@htmlPreproc,@htmlArgCluster
                    ]])
                end
            end,
        })
    end,
})

-- Auto-update buffers when files change externally
local auto_update_group = vim.api.nvim_create_augroup("AutoUpdate", {
    clear = true,
})

vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
    group = auto_update_group,
    command = "checktime",
})

vim.api.nvim_create_autocmd("FileChangedShellPost", {
    group = auto_update_group,
    callback = function()
        vim.notify("Buffer updated from disk.", vim.log.levels.INFO)
    end,
})

local group_help = vim.api.nvim_create_augroup("RkHelp", {
    clear = true,
})
vim.api.nvim_create_autocmd("FileType", {
    group = group_help,
    pattern = "help",
    callback = function(args)
        vim.keymap.set("n", "gd", "<C-]>", {
            silent = true,
            buffer = args.buf,
            desc = "Help: Jump to tag",
        })
    end,
})

local function apply_transparency()
    -- if vim.env.TERM_PROGRAM == "WarpTerminal" then
    local transparent_groups = {
        "Normal",
        "NormalNC",
        "NormalFloat",
        "FloatBorder",
        "SignColumn",
        "LineNr",
        "CursorLineNr",
        "Folded",
        "NonText",
        "SpecialKey",
        "EndOfBuffer",
        "MsgArea",
    }

    for _, group in ipairs(transparent_groups) do
        vim.api.nvim_set_hl(0, group, { bg = "none", ctermbg = "none" })
    end

    -- Give nvim-tree its own opaque background so it is clearly distinct
    -- from the transparent main buffer. Set here so it survives ColorScheme.
    -- Covers the whole window incl. blank space below the file list.
    local tree_bg = "#24283b" -- tokyonight bg_highlight
    for _, group in ipairs({
        "NvimTreeNormal",
        "NvimTreeNormalNC",
        "NvimTreeEndOfBuffer",
        "NvimTreeSignColumn",
    }) do
        vim.api.nvim_set_hl(0, group, { bg = tree_bg, ctermbg = 239 })
    end
    -- end
end

-- Run on startup and re-apply whenever a colorscheme changes
vim.api.nvim_create_autocmd({ "VimEnter", "ColorScheme" }, {
    pattern = "*",
    callback = apply_transparency,
})

-- =================================================================================================
-- NVIM_PLUGIN_MANAGER
-- =================================================================================================
-- Install the lazy.nvim plugin manager
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "--branch=stable",
        lazyrepo,
        lazypath,
    })
    if vim.v.shell_error ~= 0 then
        error("Error cloning lazy.nvim:\n" .. out)
    end
end
vim.opt.rtp:prepend(lazypath)

-- Lazy plugins table and helper function
local lazy_plugins = {}
local function add_lazy(config)
    table.insert(lazy_plugins, config)
end

-- =================================================================================================
-- NVIM_PLUGINS
-- =================================================================================================
add_lazy({
    "modulomedito/rookie_git.nvim",
    dependencies = {
        "sindrets/diffview.nvim",
        "lewis6991/gitsigns.nvim",
        "modulomedito/gitgraph.nvim",
        "modulomedito/vim-fugitive",
    },
    config = function()
        require("rookie_git").setup()
    end,
})

add_lazy({
    "modulomedito/rookie_mdlint.nvim",
    dependencies = { "stevearc/conform.nvim" },
    config = function()
        require("rookie_mdlint").setup()
    end,
})

add_lazy({
    "modulomedito/rookie_enhance_nvimtree.nvim",
    dependencies = { "nvim-tree/nvim-tree.lua" },
    config = function()
        require("rookie_enhance_nvimtree").setup()
        vim.api.nvim_create_autocmd("User", {
            pattern = "OilActionsPost",
            callback = function()
                require("nvim-tree.api").tree.reload()
            end,
        })
    end,
})

add_lazy({
    "modulomedito/rookie_smooth.nvim",
    config = function()
        require("rookie_smooth").setup()
    end,
})

add_lazy({
    "modulomedito/rookie_project.nvim",
    config = function()
        require("rookie_project").setup()
    end,
})

add_lazy({
    "modulomedito/rookie_c.nvim",
    config = function()
        require("rookie_c").setup()
    end,
})

-- add_lazy({
--     "modulomedito/rookie_outliner.nvim",
--     config = function()
--         require("rookie_c").setup()
--     end,
-- })

add_lazy({
    "modulomedito/rookie_ssl.nvim",
    config = function()
        require("rookie_ssl").setup()
    end,
})

add_lazy({
    "modulomedito/rookie_ai.nvim",
    config = function()
        require("rookie_ai").setup()
    end,
})

add_lazy({
    "modulomedito/rookie_textmanip.nvim",
    config = function()
        require("rookie_textmanip").setup()
    end,
})

add_lazy({
    "modulomedito/rookie_tag.nvim",
    config = function()
        require("rookie_tag").setup()
    end,
})

add_lazy({
    "modulomedito/rookie_hex.nvim",
    config = function()
        require("rookie_hex").setup()
    end,
})

add_lazy({
    "modulomedito/rookie_gitlab.nvim",
    config = function()
        require("rookie_gitlab").setup()
    end,
})

add_lazy({
    "modulomedito/rookie_rg.nvim",
    config = function()
        require("rookie_rg").setup()
    end,
})

-- add_lazy({
--     "modulomedito/rookie_enhance_telescope.nvim",
--     dependencies = {
--         "nvim-telescope/telescope.nvim",
--     },
--     config = function()
--         require("rookie_enhance_telescope").setup()
--     end,
-- })

add_lazy({ "dhruvasagar/vim-table-mode" })

add_lazy({
    "modulomedito/rookie_lsp.nvim",
    dependencies = {
        "neovim/nvim-lspconfig",
        {
            "williamboman/mason.nvim",
            opts = {},
        },
        "williamboman/mason-lspconfig.nvim",
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        {
            "j-hui/fidget.nvim",
            opts = {},
        },
    },
    config = function()
        require("rookie_lsp").setup()
    end,
})

-- Toggle by :ZenMode
add_lazy({ "folke/zen-mode.nvim" })

add_lazy({ "NMAC427/guess-indent.nvim" })

-- Easy motion
add_lazy({ "easymotion/vim-easymotion" })

-- CJK character formatter
add_lazy({
    "hotoo/pangu.vim",
    config = function()
        vim.g.pangu_rule_fullwidth_punctuation = 1
    end,
})

-- Highlight words/patterns
add_lazy({
    "azabiong/vim-highlighter",
    config = function()
        vim.keymap.set({ "n", "v" }, "f<Del>", ":<C-u>Hi clear<CR>", {
            silent = true,
            desc = "Clear highlighters",
        })
        vim.keymap.set({ "n" }, "<leader>lh", ":Hi{<CR>", {
            silent = true,
            desc = "Left highlighters",
        })
        vim.keymap.set({ "n" }, "<leader>ll", ":Hi}<CR>", {
            silent = true,
            desc = "Right highlighters",
        })
        vim.keymap.set({ "n" }, "<leader>lH", ":Hi[<CR>", {
            silent = true,
            desc = "Left same color highlighters",
        })
        vim.keymap.set({ "n" }, "<leader>lL", ":Hi]<CR>", {
            silent = true,
            desc = "Right same color highlighters",
        })
    end,
})

-- Calculator
add_lazy({ "fedorenchik/VimCalc3" })

-- Surround with characters
add_lazy({ "tpope/vim-surround" })

-- Text alignment
add_lazy({ "junegunn/vim-easy-align" })

-- Syntax highlight
add_lazy({ "vim-polyglot/vim-polyglot" })

-- PlantUML
add_lazy({
    "charlesnicholson/plantuml.nvim",
    opts = {
        auto_start = true,
        auto_update = true,
        http_port = 8764,
        plantuml_server_url = "http://www.plantuml.com/plantuml",
        auto_launch_browser = "never",
    },
})

add_lazy({
    "brianhuster/live-preview.nvim",
    dependencies = {
        -- You can choose one of the following pickers
        "nvim-telescope/telescope.nvim",
        "ibhagwan/fzf-lua",
        "echasnovski/mini.pick",
        "folke/snacks.nvim",
    },
})

-- Mardkown Table Wrap
add_lazy({
    "ice345/markdown-table-wrap.nvim",
    opts = {
        auto_preview = false,
    },
    keys = {
        {
            "<leader>mt",
            "<cmd>MarkdownTableTogglePreview<cr>",
            desc = "Toggle Markdown table preview",
        },
        { "<leader>mp", "<cmd>MarkdownTablePreview<cr>", desc = "Preview Markdown tables" },
        {
            "<leader>mf",
            "<cmd>MarkdownTableFloatPreview<cr>",
            desc = "Float Markdown table preview",
        },
        {
            "<leader>mr",
            "<cmd>MarkdownTableToggleReader<cr>",
            desc = "Toggle Markdown table reader",
        },
        {
            "<leader>mi",
            "<cmd>MarkdownTableToggleInline<cr>",
            desc = "Toggle Markdown table inline view",
        },
        { "<leader>me", "<cmd>MarkdownTableEditSource<cr>", desc = "Edit Markdown source" },
        {
            "<leader>mc",
            "<cmd>MarkdownTableClosePreview<cr>",
            desc = "Close Markdown table preview",
        },
        {
            "<leader>mT",
            "<cmd>MarkdownTableToggleAutoPreview<cr>",
            desc = "Toggle auto Markdown table preview",
        },
        {
            "<leader>mq",
            "<cmd>MarkdownTableToggleInlineViewport<cr>",
            desc = "Toggle inline table viewport",
        },
        { "<leader><Tab>", "<cmd>MarkdownTableNextCell<cr>", desc = "Next table cell" },
        { "<leader><leader><Tab>", "<cmd>MarkdownTablePrevCell<cr>", desc = "Previous table cell" },
        { "]r", "<cmd>MarkdownTableNextRow<cr>", desc = "Next table row" },
        { "[r", "<cmd>MarkdownTablePrevRow<cr>", desc = "Previous table row" },
        {
            "<leader>mj",
            function()
                require("markdown-table-wrap").scroll_view(vim.v.count1)
            end,
            desc = "Scroll rendered table down",
        },
        {
            "<leader>mk",
            function()
                require("markdown-table-wrap").scroll_view(-vim.v.count1)
            end,
            desc = "Scroll rendered table up",
        },
        { "<leader>mgg", "<cmd>MarkdownTableScrollTop<cr>", desc = "Scroll rendered table to top" },
        {
            "<leader>mG",
            "<cmd>MarkdownTableScrollBottom<cr>",
            desc = "Scroll rendered table to bottom",
        },
    },
})

-- Draw ASCII graph
add_lazy({
    "jbyuki/venn.nvim",
    config = function()
        -- venn.nvim: enable or disable keymappings
        function _G.ToggleVenn()
            local venn_enabled = vim.inspect(vim.b.venn_enabled)
            if venn_enabled == "nil" then
                vim.b.venn_enabled = true
                vim.cmd([[setlocal ve=all]])
                -- draw a line on HJKL keystokes
                vim.api.nvim_buf_set_keymap(0, "n", "J", "<C-v>j:VBox<CR>", { noremap = true })
                vim.api.nvim_buf_set_keymap(0, "n", "K", "<C-v>k:VBox<CR>", { noremap = true })
                vim.api.nvim_buf_set_keymap(0, "n", "L", "<C-v>l:VBox<CR>", { noremap = true })
                vim.api.nvim_buf_set_keymap(0, "n", "H", "<C-v>h:VBox<CR>", { noremap = true })
                -- draw a box by pressing "<CR>" with visual selection
                vim.api.nvim_buf_set_keymap(0, "v", "<CR>", ":VBox<CR>", { noremap = true })
            else
                vim.cmd([[setlocal ve=]])
                vim.api.nvim_buf_del_keymap(0, "n", "J")
                vim.api.nvim_buf_del_keymap(0, "n", "K")
                vim.api.nvim_buf_del_keymap(0, "n", "L")
                vim.api.nvim_buf_del_keymap(0, "n", "H")
                vim.api.nvim_buf_del_keymap(0, "v", "<CR>")
                vim.b.venn_enabled = nil
            end
        end
        -- toggle keymappings for venn using <leader>ve
        vim.api.nvim_set_keymap("n", "<leader>ve", ":lua ToggleVenn()<CR>", { noremap = true })
    end,
})

-- Show vim marks
add_lazy({ "kshenoy/vim-signature" })

add_lazy({
    "stevearc/oil.nvim",
    config = function()
        require("oil").setup()
    end,
})

add_lazy({
    "sphamba/smear-cursor.nvim",
    config = function()
        if not vim.g.neovide then
            require("smear_cursor").setup()
        end
    end,
})

add_lazy({
    "MagicDuck/grug-far.nvim",
    config = function()
        local function get_visual_selection()
            local saved_reg = vim.fn.getreg("v")
            vim.cmd('noau normal! "vy')
            local text = vim.fn.getreg("v")
            vim.fn.setreg("v", saved_reg)
            text = text:gsub("\n", "")
            return text
        end

        local function open_grugfar(opts)
            local ok, grugfar = pcall(require, "grug-far")
            if not ok then
                vim.notify("grug-far is not installed", vim.log.levels.WARN)
                return
            end

            local base = {
                startInInsertMode = false,
                prefills = {
                    paths = vim.fn.getcwd(),
                },
            }
            local final_opts = vim.tbl_deep_extend("force", base, opts or {})
            grugfar.open(final_opts)
        end

        vim.keymap.set("n", "<leader><F2>", function()
            local search_text = vim.fn.expand("<cword>")
            open_grugfar({ prefills = { search = search_text } })
        end, { desc = "Rookie Global Replace (grug-far)" })

        vim.keymap.set("v", "<leader><F2>", function()
            local text = get_visual_selection()
            open_grugfar({ prefills = { search = text } })
        end, { desc = "Global Replace Selection (Rookie Toys, grug-far)" })

        vim.keymap.set("n", "<leader><leader><F2>", function()
            if vim.fn.exists(":RkGlobalReplaceUndo") == 2 then
                vim.cmd("RkGlobalReplaceUndo")
                return
            end
            vim.notify(
                "Global replace undo is only available in Telescope flow",
                vim.log.levels.INFO
            )
        end, { desc = "Rookie Global Replace Undo" })
    end,
})

-- Fuzzy Finder (files, lsp, etc)
add_lazy({
    "nvim-telescope/telescope.nvim",
    enabled = true,
    event = "VimEnter",
    dependencies = {
        "nvim-lua/plenary.nvim",
        {
            "nvim-telescope/telescope-fzf-native.nvim",
            build = "make",
            cond = function()
                return vim.fn.executable("make") == 1
            end,
        },
        { "nvim-telescope/telescope-ui-select.nvim" },
        {
            "nvim-tree/nvim-web-devicons",
            enabled = vim.g.have_nerd_font,
        },
    },
    config = function()
        require("telescope").setup({
            defaults = {
                cache_picker = { num_pickers = 0 },
            },
            extensions = {
                ["ui-select"] = { require("telescope.themes").get_dropdown() },
            },
        })

        pcall(require("telescope").load_extension, "fzf")
        pcall(require("telescope").load_extension, "ui-select")

        local builtin = require("telescope.builtin")
        -- vim.keymap.set("n", "<leader>sf", builtin.find_files, {
        --     desc = "[S]earch [F]iles",
        -- })
        -- vim.keymap.set("n", "<C-p>", builtin.find_files, {
        --     desc = "[S]earch [F]iles",
        -- })
        vim.keymap.set("n", "<C-p>", function()
            require("telescope.builtin").find_files({ cwd = vim.fn.getcwd() })
        end, { desc = "Search Files" })

        -- vim.keymap.set("n", "<leader>sh", builtin.help_tags, {
        --     desc = "[S]earch [H]elp",
        -- })
        -- vim.keymap.set("n", "<leader>sk", builtin.keymaps, {
        --     desc = "[S]earch [K]eymaps",
        -- })
        -- vim.keymap.set("n", "<leader>ss", builtin.builtin, {
        --     desc = "[S]earch [S]elect Telescope",
        -- })
        -- vim.keymap.set({ "n", "v" }, "<leader>sw", builtin.grep_string, {
        --     desc = "[S]earch current [W]ord",
        -- })
        -- vim.keymap.set("n", "<leader>sg", builtin.live_grep, {
        --     desc = "[S]earch by [G]rep",
        -- })
        -- vim.keymap.set("n", "<leader>sd", builtin.diagnostics, {
        --     desc = "[S]earch [D]iagnostics",
        -- })
        -- vim.keymap.set("n", "<leader>sr", builtin.resume, {
        --     desc = "[S]earch [R]esume",
        -- })
        -- vim.keymap.set("n", "<leader>s.", builtin.oldfiles, {
        --     desc = '[S]earch Recent Files ("." for repeat)',
        -- })
        -- vim.keymap.set("n", "<leader>sc", builtin.commands, {
        --     desc = "[S]earch [C]ommands",
        -- })
        -- vim.keymap.set("n", "<leader>b", builtin.buffers, {
        --     desc = "[ ] Find existing buffers",
        -- })

        -- vim.api.nvim_create_autocmd("LspAttach", {
        --     group = vim.api.nvim_create_augroup("telescope-lsp-attach", {
        --         clear = true,
        --     }),
        --     callback = function(event)
        --         local buf = event.buf
        --         vim.keymap.set("n", "grr", builtin.lsp_references, {
        --             buffer = buf,
        --             desc = "[G]oto [R]eferences",
        --         })
        --         vim.keymap.set("n", "gri", builtin.lsp_implementations, {
        --             buffer = buf,
        --             desc = "[G]oto [I]mplementation",
        --         })
        --         vim.keymap.set("n", "grd", builtin.lsp_definitions, {
        --             buffer = buf,
        --             desc = "[G]oto [D]efinition",
        --         })
        --         vim.keymap.set("n", "gO", builtin.lsp_document_symbols, {
        --             buffer = buf,
        --             desc = "Open Document Symbols",
        --         })
        --         vim.keymap.set("n", "gW", builtin.lsp_dynamic_workspace_symbols, {
        --             buffer = buf,
        --             desc = "Open Workspace Symbols",
        --         })
        --         vim.keymap.set("n", "grt", builtin.lsp_type_definitions, {
        --             buffer = buf,
        --             desc = "[G]oto [T]ype Definition",
        --         })
        --     end,
        -- })

        -- vim.keymap.set("n", "<leader>/", function()
        --     builtin.current_buffer_fuzzy_find(require("telescope.themes").get_dropdown({
        --         winblend = 10,
        --         previewer = false,
        --     }))
        -- end, {
        --     desc = "[/] Fuzzily search in current buffer",
        -- })
        --
        -- vim.keymap.set("n", "<leader>s/", function()
        --     builtin.live_grep({
        --         grep_open_files = true,
        --         prompt_title = "Live Grep in Open Files",
        --     })
        -- end, {
        --     desc = "[S]earch [/] in Open Files",
        -- })
        --
        -- vim.keymap.set("n", "<leader>sn", function()
        --     builtin.find_files({
        --         cwd = vim.fn.stdpath("config"),
        --     })
        -- end, {
        --     desc = "[S]earch [N]eovim files",
        -- })
    end,
})

-- Spaces between half-width punctuation/quotes and full-width chars,
-- e.g. "abc,中文" -> "abc, 中文" and 中文"引用"中文 -> 中文 "引用" 中文.
-- Straight quotes alternate open/close within each line, so a closing
-- quote never gets a space before it. Full-width punctuation (，。： etc.)
-- never gets extra spaces around it.
local function is_fullwidth_punct(ch)
    local cp = vim.fn.char2nr(ch)
    if cp == 0 then
        return false
    end
    return (cp >= 0x3000 and cp <= 0x303F) -- CJK punctuation
        or (cp >= 0xFF01 and cp <= 0xFF65) -- fullwidth forms
        or (cp >= 0x2014 and cp <= 0x2015) -- — ―
        or (cp >= 0x2018 and cp <= 0x201D) -- ‘ ’ “ ”
        or cp == 0x2026 -- …
end

local function space_punct_and_quotes()
    vim.cmd([[%s/\([,;:!?.%]\)\([^ -~]\)/\1 \2/ge]])
    for lnum = 1, vim.fn.line("$") do
        local line = vim.api.nvim_buf_get_lines(0, lnum - 1, lnum, false)[1] or ""
        if line:find('"', 1, true) then
            local chars = vim.fn.split(line, "\\zs")
            local out = {}
            local depth = 0
            local pending_space = false
            local changed = false
            for i, ch in ipairs(chars) do
                if ch == '"' then
                    if depth == 0 then
                        -- Opening quote: space before a preceding full-width char
                        local prev = (i > 1) and chars[i - 1] or ""
                        if #prev > 1 and not is_fullwidth_punct(prev) then
                            table.insert(out, " ")
                            changed = true
                        end
                        depth = 1
                    else
                        -- Closing quote: space after a following full-width char
                        local nxt = (i < #chars) and chars[i + 1] or ""
                        if #nxt > 1 and not is_fullwidth_punct(nxt) then
                            pending_space = true
                            changed = true
                        end
                        depth = 0
                    end
                else
                    if pending_space then
                        table.insert(out, " ")
                        pending_space = false
                    end
                end
                table.insert(out, ch)
            end
            if changed then
                vim.api.nvim_buf_set_lines(0, lnum - 1, lnum, false, { table.concat(out) })
            end
        end
    end
end

add_lazy({
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
        {
            "<leader>fof",
            function()
                require("conform").format({
                    async = true,
                    lsp_format = "fallback",
                })
            end,
            mode = "",
            desc = "[F]ormat buffer",
        },
        {
            "<leader>fo,",
            function()
                local mode = vim.fn.mode()
                local range
                if mode == "v" or mode == "V" or mode == "\x16" then
                    local start_lnum = vim.fn.line("'<")
                    local end_lnum = vim.fn.line("'>")
                    range = tostring(start_lnum) .. "," .. tostring(end_lnum)
                    vim.api.nvim_feedkeys(
                        vim.api.nvim_replace_termcodes("<Esc>", true, false, true),
                        "n",
                        false
                    )
                else
                    range = "%"
                end
                vim.cmd("normal! m6")
                local saved_vcol = vim.fn.virtcol(".")
                vim.cmd(range .. "s/，/, /ge")
                vim.cmd(range .. "s/、/, /ge")
                vim.cmd("noh")
                vim.cmd("normal! `6")
                local lnum = vim.fn.line(".")
                local byte_col = vim.fn.virtcol2col(0, lnum, saved_vcol) or 1
                vim.fn.cursor(lnum, math.max(byte_col, 1))
            end,
            mode = { "n", "v" },
            desc = "Convert full-width ， to half-width , ",
        },
        {
            "<leader>fo.",
            function()
                local mode = vim.fn.mode()
                local range
                if mode == "v" or mode == "V" or mode == "\x16" then
                    local start_lnum = vim.fn.line("'<")
                    local end_lnum = vim.fn.line("'>")
                    range = tostring(start_lnum) .. "," .. tostring(end_lnum)
                    vim.api.nvim_feedkeys(
                        vim.api.nvim_replace_termcodes("<Esc>", true, false, true),
                        "n",
                        false
                    )
                else
                    range = "%"
                end
                vim.cmd("normal! m6")
                local saved_vcol = vim.fn.virtcol(".")
                vim.cmd(range .. "s/。/. /ge")
                vim.cmd("noh")
                vim.cmd("normal! `6")
                local lnum = vim.fn.line(".")
                local byte_col = vim.fn.virtcol2col(0, lnum, saved_vcol) or 1
                vim.fn.cursor(lnum, math.max(byte_col, 1))
            end,
            mode = { "n", "v" },
            desc = "Convert full-width 。 to half-width . ",
        },
        {
            "<leader>fo)",
            function()
                local mode = vim.fn.mode()
                local range
                if mode == "v" or mode == "V" or mode == "\x16" then
                    local start_lnum = vim.fn.line("'<")
                    local end_lnum = vim.fn.line("'>")
                    range = tostring(start_lnum) .. "," .. tostring(end_lnum)
                    vim.api.nvim_feedkeys(
                        vim.api.nvim_replace_termcodes("<Esc>", true, false, true),
                        "n",
                        false
                    )
                else
                    range = "%"
                end
                vim.cmd("normal! m6")
                local saved_vcol = vim.fn.virtcol(".")
                vim.cmd(range .. "s/（/ (/ge")
                vim.cmd(range .. "s/）/) /ge")
                vim.cmd("noh")
                vim.cmd("normal! `6")
                local lnum = vim.fn.line(".")
                local byte_col = vim.fn.virtcol2col(0, lnum, saved_vcol) or 1
                vim.fn.cursor(lnum, math.max(byte_col, 1))
            end,
            mode = { "n", "v" },
            desc = "Convert full-width （） to half-width ( )",
        },
        {
            "<leader>fo;",
            function()
                local mode = vim.fn.mode()
                local range
                if mode == "v" or mode == "V" or mode == "\x16" then
                    local start_lnum = vim.fn.line("'<")
                    local end_lnum = vim.fn.line("'>")
                    range = tostring(start_lnum) .. "," .. tostring(end_lnum)
                    vim.api.nvim_feedkeys(
                        vim.api.nvim_replace_termcodes("<Esc>", true, false, true),
                        "n",
                        false
                    )
                else
                    range = "%"
                end
                vim.cmd("normal! m6")
                local saved_vcol = vim.fn.virtcol(".")
                vim.cmd(range .. "s/：/: /ge")
                vim.cmd(range .. "s/；/; /ge")
                vim.cmd("noh")
                vim.cmd("normal! `6")
                local lnum = vim.fn.line(".")
                local byte_col = vim.fn.virtcol2col(0, lnum, saved_vcol) or 1
                vim.fn.cursor(lnum, math.max(byte_col, 1))
            end,
            mode = { "n", "v" },
            desc = "Convert full-width : ; to half-width :; ",
        },
        {
            '<leader>fo"',
            function()
                local mode = vim.fn.mode()
                local range
                if mode == "v" or mode == "V" or mode == "\x16" then
                    local start_lnum = vim.fn.line("'<")
                    local end_lnum = vim.fn.line("'>")
                    range = tostring(start_lnum) .. "," .. tostring(end_lnum)
                    vim.api.nvim_feedkeys(
                        vim.api.nvim_replace_termcodes("<Esc>", true, false, true),
                        "n",
                        false
                    )
                else
                    range = "%"
                end
                vim.cmd("normal! m6")
                local saved_vcol = vim.fn.virtcol(".")
                vim.cmd(range .. 's/“/"/ge')
                vim.cmd(range .. 's/”/"/ge')
                vim.cmd("noh")
                vim.cmd("normal! `6")
                local lnum = vim.fn.line(".")
                local byte_col = vim.fn.virtcol2col(0, lnum, saved_vcol) or 1
                vim.fn.cursor(lnum, math.max(byte_col, 1))
            end,
            mode = { "n", "v" },
            desc = "Convert full-width : ; to half-width :; ",
        },
        -- {
        --     "<M-S-f>",
        --     function()
        --         require("conform").format({
        --             lsp_fallback = true,
        --             async = false,
        --             timeout_ms = 500,
        --         })
        --         vim.api.nvim_input("<Esc>")
        --     end,
        --     mode = { "n", "v" },
        --     desc = "Format file or range (conform)",
        -- },
        {
            "<M-S-f>",
            function()
                -- Save cursor position (display column, not byte column)
                vim.cmd("normal! m6")
                local saved_vcol = vim.fn.virtcol(".")
                -- Remove trailing whitespaces
                vim.cmd("%s/\\s\\+$//e")
                vim.cmd("%s/\\r\\+$//e")
                -- Space punctuation/quotes vs full-width chars (md/txt only)
                if vim.bo.filetype == "markdown" or vim.bo.filetype == "text" then
                    space_punct_and_quotes()
                end
                -- LSP format
                local ok, conform = pcall(require, "conform")
                if ok then
                    conform.format({
                        lsp_fallback = true,
                        async = false,
                    })
                else
                    vim.lsp.buf.format()
                end
                -- Save file
                vim.cmd("w")
                -- Restore cursor: mark for line, virtcol2col for correct display column
                vim.cmd("normal! `6")
                local lnum = vim.fn.line(".")
                local byte_col = vim.fn.virtcol2col(0, lnum, saved_vcol) or 1
                vim.fn.cursor(lnum, math.max(byte_col, 1))
                vim.cmd("normal! zz")
                vim.cmd("noh")
            end,
            mode = "n",
            desc = "Format and save (conform); md/txt spacing",
        },
        {
            "<M-S-f>",
            function()
                -- Exit insert mode via feedkeys (process now so formatting runs in normal mode)
                vim.api.nvim_feedkeys(
                    vim.api.nvim_replace_termcodes("<Esc>", true, false, true),
                    "n",
                    false
                )
                -- Save cursor position (display column, not byte column)
                vim.cmd("normal! m6")
                local saved_vcol = vim.fn.virtcol(".")
                -- Remove trailing whitespaces
                vim.cmd("%s/\\s\\+$//e")
                vim.cmd("%s/\\r\\+$//e")
                -- Space punctuation/quotes vs full-width chars (md/txt only)
                if vim.bo.filetype == "markdown" or vim.bo.filetype == "text" then
                    space_punct_and_quotes()
                end
                -- LSP format
                local ok, conform = pcall(require, "conform")
                if ok then
                    conform.format({
                        lsp_fallback = true,
                        async = false,
                    })
                else
                    vim.lsp.buf.format()
                end
                -- Save file
                vim.cmd("w")
                -- Restore cursor: mark for line, virtcol2col for correct display column
                vim.cmd("normal! `6")
                local lnum = vim.fn.line(".")
                local byte_col = vim.fn.virtcol2col(0, lnum, saved_vcol) or 1
                vim.fn.cursor(lnum, math.max(byte_col, 1))
                vim.cmd("normal! zz")
                vim.cmd("noh")
                vim.api.nvim_feedkeys("a", "n", false) -- "a" = after cursor, undoes <Esc> left-shift
            end,
            mode = "i",
            desc = "Format and save (conform), stay in insert; md/txt spacing",
        },
    },
    opts = {
        notify_on_error = false,
        format_on_save = false,
        formatters_by_ft = {
            lua = { "stylua" },
            c = {
                "clang-format",
                "uncrustify",
                stop_after_first = true,
            },
            cpp = {
                "clang-format",
                "uncrustify",
                stop_after_first = true,
            },
            python = { "autopep8", "black", "isort" },
            markdown = { "prettier" },
        },
        formatters = {
            prettier = {
                prepend_args = { "--tab-width", "4" },
            },
            prettierd = {
                prepend_args = { "--tab-width", "4" },
            },
        },
    },
})

-- Autocompletion
add_lazy({
    "saghen/blink.cmp",
    event = "VimEnter",
    version = "1.*",
    dependencies = {
        {
            "L3MON4D3/LuaSnip",
            version = "2.*",
            build = (function()
                if vim.fn.has("win32") == 1 or vim.fn.executable("make") == 0 then
                    return
                end
                return "make install_jsregexp"
            end)(),
        },
    },
    opts = {
        keymap = {
            preset = "enter",
            -- In the CodeCompanion chat buffer Tab accepts the completion, like <CR>;
            -- everywhere else Tab keeps jumping through snippets
            ["<Tab>"] = {
                function(cmp)
                    if cmp.snippet_active() then
                        return cmp.snippet_forward()
                    end
                    if vim.bo.filetype == "codecompanion" then
                        return cmp.select_and_accept()
                    end
                end,
                "snippet_forward",
                "fallback",
            },
        },
        appearance = {
            nerd_font_variant = "mono",
        },
        completion = {
            documentation = {
                auto_show = false,
                auto_show_delay_ms = 500,
            },
        },
        sources = {
            default = { "lsp", "path", "snippets" },
        },
        snippets = {
            preset = "luasnip",
        },
        fuzzy = {
            implementation = "lua",
        },
        signature = {
            enabled = true,
        },
    },
})

-- Colorscheme
add_lazy({
    "folke/tokyonight.nvim",
    priority = 1000,
    config = function()
        require("tokyonight").setup({
            styles = {
                sidebars = "bg",
                floats = "transparent",
                comments = {
                    italic = false,
                },
            },
        })
        vim.cmd.colorscheme("tokyonight-night")
    end,
})

-- Highlight todo, notes, etc in comments
add_lazy({
    "folke/todo-comments.nvim",
    event = "VimEnter",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
        signs = false,
    },
})

-- Collection of various small independent plugins/modules
add_lazy({
    "nvim-mini/mini.nvim",
    config = function()
        require("mini.ai").setup({
            n_lines = 500,
        })
        require("mini.surround").setup()
        local statusline = require("mini.statusline")
        statusline.setup({
            use_icons = vim.g.have_nerd_font,
        })
        ---@diagnostic disable-next-line: duplicate-set-field
        statusline.section_location = function()
            return "%2l:%-2v %p%%" .. require("rookie_ai").statusline()
        end
    end,
})

-- Highlight, edit, and navigate code
add_lazy({
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    branch = "main",
    config = function()
        local parsers = {
            "bash",
            "c",
            "diff",
            "html",
            "lua",
            "luadoc",
            "markdown",
            "markdown_inline",
            "query",
            "vim",
            "vimdoc",
        }
        require("nvim-treesitter").install(parsers)

        local function treesitter_try_attach(buf, language)
            if not vim.treesitter.language.add(language) then
                return
            end
            vim.treesitter.start(buf, language)
            vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end

        local available_parsers = require("nvim-treesitter").get_available()
        vim.api.nvim_create_autocmd("FileType", {
            callback = function(args)
                local buf, filetype = args.buf, args.match
                if filetype == "markdown" then
                    return
                end
                local language = vim.treesitter.language.get_lang(filetype)
                if not language then
                    return
                end
                local installed_parsers = require("nvim-treesitter").get_installed("parsers")
                if vim.tbl_contains(installed_parsers, language) then
                    treesitter_try_attach(buf, language)
                elseif vim.tbl_contains(available_parsers, language) then
                    require("nvim-treesitter").install(language):await(function()
                        treesitter_try_attach(buf, language)
                    end)
                else
                    treesitter_try_attach(buf, language)
                end
            end,
        })
    end,
})

-- Show the enclosing context (function/class/etc.) at the top of the window
add_lazy({
    "nvim-treesitter/nvim-treesitter-context",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    opts = {
        enable = true,
        max_lines = 0,
    },
})

-- Useful plugin to show you pending keybinds.
add_lazy({
    "folke/which-key.nvim",
    event = "VimEnter",
    opts = {
        -- Delay between pressing a key and opening which-key (milliseconds)
        delay = 0,
        icons = {
            mappings = vim.g.have_nerd_font,
        },
        -- Document existing key chains
        spec = {
            {
                "<leader>s",
                group = "[S]earch",
                mode = { "n", "v" },
            },
            {
                "<leader>t",
                group = "[T]oggle",
            }, -- Enable gitsigns recommended keymaps first
            {
                "<leader>h",
                group = "Git [H]unk",
                mode = { "n", "v" },
            },
            {
                "gr",
                group = "LSP Actions",
                mode = { "n" },
            },
        },
    },
})

add_lazy({
    "L3MON4D3/LuaSnip",
    event = "InsertEnter",
    config = function()
        local ls = require("luasnip")
        local s = ls.snippet
        local t = ls.text_node
        local i = ls.insert_node
        local f = ls.function_node

        -- Helper to get filename without extension
        local function get_filename_no_ext()
            return vim.fn.expand("%:t:r")
        end

        -- Helper to get filename for include guard (e.g., FILE_H)
        local function get_year()
            return os.date("%Y")
        end

        local function get_guard()
            local fname = vim.fn.expand("%:t")
            return fname:upper():gsub("%.", "_")
        end

        local doxy = s("doxy", {
            t({
                "/// @brief",
                "/// @details",
                "/// @param[in] None",
                "/// @param[in,out] None",
                "/// @param[out] None",
                "/// @return void",
                "/// @retval None",
            }),
        })

        local adoxy = s("adoxy", {
            t({
                "/// @par AUTOSAR API",
                "/// - Service name:",
                "/// - Syntax:",
                "/// - Service ID[hex]:",
                "/// - Sync/Async:",
                "/// - Reentrancy:",
                "/// - Parameters (in):",
                "/// - Parameters (inout):",
                "/// - Parameters (out):",
                "/// - Return value:",
                "/// - Description:",
                "/// - Available via:",
                "/// @details",
                "/// - Traceability:",
            }),
        })

        local c80 = s("c80", {
            t({
                "//==============================================================================",
                "",
            }),
            t("/// @file       "),
            f(get_filename_no_ext),
            t(".c"),
            t({ "", "/// @author     " }),
            i(1, "User"),
            t(" ("),
            i(2, "user@email.com"),
            t({
                ")",
                "/// @brief",
                "/// @copyright  Copyright (C) ",
            }),
            f(get_year),
            t({
                ". All rights reserved.",
                "/// @details",
                "//==============================================================================",
                "//==============================================================================",
                "// INCLUDE",
                "//==============================================================================",
                '#include "',
            }),
            f(get_filename_no_ext),
            t('.h"'),
            t({
                "",
                "",
                "//==============================================================================",
                "// IMPORTED SWITCH CHECK",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PRIVATE DEFINE",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PRIVATE TYPEDEF",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PRIVATE ENUM",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PRIVATE STRUCT",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PRIVATE UNION",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PRIVATE FUNCTION DECLARATION",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PRIVATE VARIABLE DEFINITION",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PUBLIC VARIABLE DEFINITION",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PUBLIC FUNCTION DEFINITION",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PRIVATE FUNCTION DEFINITION",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// TEST",
                "//==============================================================================",
            }),
        })

        local ac80 = s("ac80", {
            t({
                "//==============================================================================",
                "",
            }),
            t("/// @file       "),
            f(get_filename_no_ext),
            t(".c"),
            t({ "", "/// @author     " }),
            i(1, "User"),
            t(" ("),
            i(2, "user@email.com"),
            t({
                ")",
                "/// @brief",
                "/// @copyright  Copyright (C) ",
            }),
            f(get_year),
            t({
                ". All rights reserved.",
                "/// @details",
                "//==============================================================================",
                "//==============================================================================",
                "// INCLUDE",
                "//==============================================================================",
                '#include "',
            }),
            f(get_filename_no_ext),
            t('.h"'),
            t({
                "",
                "",
                "//==============================================================================",
                "// IMPORTED SWITCH CHECK",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PRIVATE DEFINE",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PRIVATE TYPEDEF",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PRIVATE ENUM",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PRIVATE STRUCT",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PRIVATE UNION",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PRIVATE FUNCTION DECLARATION",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PRIVATE VARIABLE DEFINITION",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PUBLIC VARIABLE DEFINITION",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PUBLIC FUNCTION DEFINITION",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PRIVATE FUNCTION DEFINITION",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// TEST",
                "//==============================================================================",
            }),
        })

        local h80 = s("h80", {
            t({
                "//==============================================================================",
                "",
            }),
            t("/// @file       "),
            f(get_filename_no_ext),
            t(".h"),
            t({ "", "/// @author     " }),
            i(1, "User"),
            t(" ("),
            i(2, "user@email.com"),
            t({
                ")",
                "/// @brief",
                "/// @copyright  Copyright (C) ",
            }),
            f(get_year),
            t({
                ". All rights reserved.",
                "/// @details",
                "//==============================================================================",
                "//==============================================================================",
                "// GUARD START",
                "//==============================================================================",
                "#ifndef ",
            }),
            f(get_guard),
            t({ "", "#define " }),
            f(get_guard),
            t({
                "",
                "#ifdef __cplusplus",
                'extern "C" {',
                "#endif",
                "//==============================================================================",
                "// INCLUDE",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PUBLIC TYPEDEF",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PUBLIC MACRO",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PUBLIC ENUM",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PUBLIC STRUCT",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PUBLIC UNION",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PUBLIC VARIABLE DECLARATION",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PUBLIC FUNCTION DECLARATION",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PUBLIC INLINE FUNCTION DEFINITION",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// GUARD END",
                "//==============================================================================",
                "#ifdef __cplusplus",
                "}",
                "#endif",
                "#endif // #ifndef ",
            }),
            f(get_guard),
        })

        local ah80 = s("ah80", {
            t({
                "//==============================================================================",
                "",
            }),
            t("/// @file       "),
            f(get_filename_no_ext),
            t(".h"),
            t({ "", "/// @author     " }),
            i(1, "User"),
            t(" ("),
            i(2, "user@email.com"),
            t({
                ")",
                "/// @brief",
                "/// @copyright  Copyright (C) ",
            }),
            f(get_year),
            t({
                ". All rights reserved.",
                "/// @details",
                "//==============================================================================",
                "//==============================================================================",
                "// GUARD START",
                "//==============================================================================",
                "#ifndef ",
            }),
            f(get_guard),
            t({ "", "#define " }),
            f(get_guard),
            t({
                "",
                "#ifdef __cplusplus",
                'extern "C"',
                "{",
                "#endif",
                "//==============================================================================",
                "// INCLUDE",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PUBLIC TYPEDEF",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PUBLIC MACRO",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PUBLIC ENUM",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PUBLIC STRUCT",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PUBLIC UNION",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PUBLIC VARIABLE DECLARATION",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PUBLIC FUNCTION DECLARATION",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// PUBLIC INLINE FUNCTION DEFINITION",
                "//==============================================================================",
                "",
                "//==============================================================================",
                "// GUARD END",
                "//==============================================================================",
                "#ifdef __cplusplus",
                "}",
                "#endif",
                "#endif // #ifndef ",
            }),
            f(get_guard),
        })

        local c0 = s("c0", {
            t("/// @file "),
            f(get_filename_no_ext),
            t(".c"),
            t({ "", "/// @author " }),
            i(1, "User"),
            t(" ("),
            i(2, "user@email.com"),
            t({
                ")",
                "/// @brief",
                "/// @copyright Copyright (C) ",
            }),
            f(get_year),
            t({
                ". All rights reserved.",
                "/// @details",
                "",
                "// INCLUDE",
                "",
                '#include "',
            }),
            f(get_filename_no_ext),
            t('.h"'),
            t({
                "",
                "",
                "// IMPORTED SWITCH CHECK",
                "",
                "// PRIVATE DEFINE",
                "",
                "// PRIVATE TYPEDEF",
                "",
                "// PRIVATE ENUM",
                "",
                "// PRIVATE STRUCT",
                "",
                "// PRIVATE UNION",
                "",
                "// PRIVATE FUNCTION DECLARATION",
                "",
                "// PRIVATE VARIABLE DEFINITION",
                "",
                "// PUBLIC VARIABLE DEFINITION",
                "",
                "// PUBLIC FUNCTION DEFINITION",
                "",
                "// PRIVATE FUNCTION DEFINITION",
                "",
                "// TEST",
            }),
        })

        local h0 = s("h0", {
            t("/// @file "),
            f(get_filename_no_ext),
            t(".h"),
            t({ "", "/// @author " }),
            i(1, "User"),
            t(" ("),
            i(2, "user@email.com"),
            t({
                ")",
                "/// @brief",
                "/// @copyright Copyright (C) ",
            }),
            f(get_year),
            t({
                ". All rights reserved.",
                "/// @details",
                "",
                "// GUARD START",
                "",
                "#ifndef ",
            }),
            f(get_guard),
            t({ "", "#define " }),
            f(get_guard),
            t({
                "",
                "#ifdef __cplusplus",
                'extern "C" {',
                "#endif",
                "",
                "// INCLUDE",
                "",
                "// PUBLIC TYPEDEF",
                "",
                "// PUBLIC DEFINE",
                "",
                "// PUBLIC ENUM",
                "",
                "// PUBLIC STRUCT",
                "",
                "// PUBLIC UNION",
                "",
                "// PUBLIC VARIABLE DECLARATION",
                "",
                "// PUBLIC FUNCTION DECLARATION",
                "",
                "// GUARD END",
                "",
                "#ifdef __cplusplus",
                "}",
                "#endif",
                "#endif // #ifndef ",
            }),
            f(get_guard),
        })

        local c100 = s("c100", {
            t({
                "//==================================================================================================",
                "",
            }),
            t("/// @file       "),
            f(get_filename_no_ext),
            t(".c"),
            t({ "", "/// @author     " }),
            i(1, "User"),
            t(" ("),
            i(2, "user@email.com"),
            t({
                ")",
                "/// @brief",
                "/// @copyright  Copyright (C) ",
            }),
            f(get_year),
            t({
                ". All rights reserved.",
                "/// @details",
                "//==================================================================================================",
                "//==================================================================================================",
                "// INCLUDE",
                "//==================================================================================================",
                '#include "',
            }),
            f(get_filename_no_ext),
            t({ '.h"' }),
            t({
                "",
                "",
                "//==================================================================================================",
                "// IMPORTED SWITCH CHECK",
                "//==================================================================================================",
                "",
                "//==================================================================================================",
                "// PRIVATE DEFINE",
                "//==================================================================================================",
                "",
                "//==================================================================================================",
                "// PRIVATE TYPEDEF",
                "//==================================================================================================",
                "",
                "//==================================================================================================",
                "// PRIVATE ENUM",
                "//==================================================================================================",
                "",
                "//==================================================================================================",
                "// PRIVATE STRUCT",
                "//==================================================================================================",
                "",
                "//==================================================================================================",
                "// PRIVATE UNION",
                "//==================================================================================================",
                "",
                "//==================================================================================================",
                "// PRIVATE FUNCTION DECLARATION",
                "//==================================================================================================",
                "",
                "//==================================================================================================",
                "// PRIVATE VARIABLE DEFINITION",
                "//==================================================================================================",
                "",
                "//==================================================================================================",
                "// PUBLIC VARIABLE DEFINITION",
                "//==================================================================================================",
                "",
                "//==================================================================================================",
                "// PUBLIC FUNCTION DEFINITION",
                "//==================================================================================================",
                "",
                "//==================================================================================================",
                "// PRIVATE FUNCTION DEFINITION",
                "//==================================================================================================",
                "",
                "//==================================================================================================",
                "// TEST",
                "//==================================================================================================",
            }),
        })

        local h100 = s("h100", {
            t({
                "//==================================================================================================",
                "",
            }),
            t("/// @file       "),
            f(get_filename_no_ext),
            t(".h"),
            t({ "", "/// @author     " }),
            i(1, "User"),
            t(" ("),
            i(2, "user@email.com"),
            t({
                ")",
                "/// @brief",
                "/// @copyright  Copyright (C) ",
            }),
            f(get_year),
            t({
                ". All rights reserved.",
                "/// @details",
                "//==================================================================================================",
                "//==================================================================================================",
                "// GUARD START",
                "//==================================================================================================",
                "#ifndef ",
            }),
            f(get_guard),
            t({ "", "#define " }),
            f(get_guard),
            t({
                "",
                "#ifdef __cplusplus",
                'extern "C" {',
                "#endif",
                "",
                "//==================================================================================================",
                "// INCLUDE",
                "//==================================================================================================",
                "",
                "//==================================================================================================",
                "// PUBLIC TYPEDEF",
                "//==================================================================================================",
                "",
                "//==================================================================================================",
                "// PUBLIC DEFINE",
                "//==================================================================================================",
                "",
                "//==================================================================================================",
                "// PUBLIC ENUM",
                "//==================================================================================================",
                "",
                "//==================================================================================================",
                "// PUBLIC STRUCT",
                "//==================================================================================================",
                "",
                "//==================================================================================================",
                "// PUBLIC UNION",
                "//==================================================================================================",
                "",
                "//==================================================================================================",
                "// PUBLIC VARIABLE DECLARATION",
                "//==================================================================================================",
                "",
                "//==================================================================================================",
                "// PUBLIC FUNCTION DECLARATION",
                "//==================================================================================================",
                "",
                "//==================================================================================================",
                "// PUBLIC INLINE FUNCTION DEFINITION",
                "//==================================================================================================",
                "",
                "//==================================================================================================",
                "// GUARD END",
                "//==================================================================================================",
                "#ifdef __cplusplus",
                "}",
                "#endif",
                "#endif // #ifndef ",
            }),
            f(get_guard),
        })

        ls.add_snippets("c", { doxy, adoxy, c80, h80, ac80, ah80, c0, h0, c100 })
        ls.add_snippets("cpp", { doxy, adoxy, c80, h80, c0, h0, h100 })

        -- Trigger and Jump keymaps
        vim.keymap.set({ "i", "s" }, "<Tab>", function()
            if ls.expand_or_jumpable() then
                ls.expand_or_jump()
            else
                vim.api.nvim_feedkeys(
                    vim.api.nvim_replace_termcodes("<Tab>", true, false, true),
                    "n",
                    false
                )
            end
        end, { silent = true, desc = "LuaSnip: Expand or jump forward" })

        vim.keymap.set({ "i", "s" }, "<S-Tab>", function()
            if ls.jumpable(-1) then
                ls.jump(-1)
            else
                vim.api.nvim_feedkeys(
                    vim.api.nvim_replace_termcodes("<S-Tab>", true, false, true),
                    "n",
                    false
                )
            end
        end, { silent = true, desc = "LuaSnip: Jump backward" })

        vim.keymap.set({ "i", "s" }, "<C-l>", function()
            if ls.choice_active() then
                ls.change_choice(1)
            end
        end, { silent = true, desc = "LuaSnip: Next choice" })
    end,
})

add_lazy({
    "olimorris/codecompanion.nvim",
    version = "^19.0.0",
    opts = {},
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-treesitter/nvim-treesitter",
    },
    config = function()
        require("codecompanion").setup(require("secret").codecompanion_setup)
        vim.keymap.set(
            { "n", "v" },
            "<leader>ca",
            "<cmd>CodeCompanionActions<cr>",
            { desc = "CodeCompanion Actions" }
        )
        vim.keymap.set(
            { "n", "v" },
            "<leader>ci",
            "<cmd>CodeCompanion<cr>",
            { desc = "CodeCompanion Inline Edit" }
        )
        vim.keymap.set(
            { "n", "v" },
            "<leader>cc",
            "<cmd>CodeCompanionChat Toggle<cr>",
            { desc = "CodeCompanion Chat Toggle" }
        )
        vim.keymap.set(
            "v",
            "<leader>cs",
            "<cmd>CodeCompanionChat Add<cr>",
            { desc = "CodeCompanion Send Selection" }
        )
    end,
})

add_lazy({
    "mistricky/codesnap.nvim",
    tag = "v2.1.1",
    config = function()
        require("codesnap").setup({
            show_line_number = true,
            highlight_color = "#ffffff20",
            show_workspace = true,
            snapshot_config = {
                theme = "candy",
                window = {
                    mac_window_bar = true,
                    shadow = {
                        radius = 20,
                        color = "#00000040",
                    },
                    margin = {
                        x = 0,
                        y = 0,
                    },
                    border = {
                        width = 1,
                        color = "#ffffff30",
                    },
                    title_config = {
                        color = "#ffffff",
                        font_family = "Pacifico",
                    },
                },
                themes_folders = {},
                fonts_folders = {},
                line_number_color = "#495162",
                command_output_config = {
                    prompt = "❯",
                    font_family = "CaskaydiaCove Nerd Font",
                    prompt_color = "#F78FB3",
                    command_color = "#98C379",
                    string_arg_color = "#ff0000",
                },
                code_config = {
                    font_family = "CaskaydiaCove Nerd Font",
                    breadcrumbs = {
                        enable = true,
                        separator = "/",
                        color = "#80848b",
                        font_family = "CaskaydiaCove Nerd Font",
                    },
                },
                -- watermark = {
                --     content = "CodeSnap.nvim",
                --     font_family = "Pacifico",
                --     color = "#ffffff",
                -- },
                background = {
                    start = {
                        x = 0,
                        y = 0,
                    },
                    ["end"] = {
                        x = "max",
                        y = 0,
                    },
                    stops = {
                        {
                            position = 0,
                            color = "#6bcba5",
                        },
                        {
                            position = 1,
                            color = "#caf4c2",
                        },
                    },
                },
            },
        })
    end,
})

-- add_lazy({
--     "tris203/precognition.nvim",
--     --event = "VeryLazy",
--     opts = {
--         -- startVisible = true,
--         -- debounceMs = 0,
--         -- showBlankVirtLine = true,
--         -- highlightFullVirtLine = false,
--         -- highlightColor = { link = "Comment" },
--         -- targetedMotionHighlightColor = { link = "PrecognitionTargetedMotionDefault" },
--         -- textObjectHighlightColors = {
--         --     { link = "DiffText" },
--         --     { link = "DiffChange" },
--         --     { link = "Visual" },
--         -- },
--         -- targetedMotionHints = {
--         --     enabled = true,
--         --     prio = 1,
--         -- },
--         -- hints = {
--         --      Caret = { text = "^", prio = 2 },
--         --      Dollar = { text = "$", prio = 1 },
--         --      MatchingPair = { text = "%", prio = 5 },
--         --      Zero = { text = "0", prio = 1 },
--         --      w = { text = "w", prio = 10 },
--         --      b = { text = "b", prio = 9 },
--         --      e = { text = "e", prio = 8 },
--         --      W = { text = "W", prio = 7 },
--         --      B = { text = "B", prio = 6 },
--         --      E = { text = "E", prio = 5 },
--         -- },
--         -- gutterHints = {
--         --     G = { text = "G", prio = 10 },
--         --     gg = { text = "gg", prio = 9 },
--         --     PrevParagraph = { text = "{", prio = 8 },
--         --     NextParagraph = { text = "}", prio = 8 },
--         -- },
--         -- disabled_fts = {
--         --     "startify",
--         -- },
--     },
-- })

-- =================================================================================================
-- NVIM_LAZY_SETUP
-- =================================================================================================
require("lazy").setup(lazy_plugins, {
    ui = {
        -- If you are using a Nerd Font: set icons to an empty table which will use the
        -- default lazy.nvim defined Nerd Font icons, otherwise define a unicode icons table
        icons = vim.g.have_nerd_font and {} or {
            cmd = "⌘",
            config = "🛠",
            event = "📅",
            ft = "📂",
            init = "⚙",
            keys = "🗝",
            plugin = "🔌",
            runtime = "💻",
            require = "🌙",
            source = "📄",
            start = "🚀",
            task = "📌",
            lazy = "💤 ",
        },
    },
})

-- =================================================================================================
-- NVIM_SCRIPTS
-- =================================================================================================
local function paste_as_markdown_table()
    local content = vim.fn.getreg("+")
    if content == "" then
        vim.notify("Clipboard is empty", vim.log.levels.WARN)
        return
    end

    local rows = {}
    local current_row = {}
    local current_field = {}
    local in_quotes = false
    local i = 1
    local len = #content

    local function is_field_all_whitespace()
        for _, ch in ipairs(current_field) do
            if not ch:match("^%s$") then
                return false
            end
        end
        return true
    end

    local function finalize_field()
        local field_str = table.concat(current_field)
        field_str = field_str:gsub("^%s+", ""):gsub("%s+$", "")
        if #field_str >= 2 and field_str:sub(1, 1) == '"' and field_str:sub(-1, -1) == '"' then
            local inner = field_str:sub(2, -2)
            inner = inner:gsub('""', '"')
            field_str = inner
        end
        table.insert(current_row, field_str)
        current_field = {}
    end

    while i <= len do
        local c = content:sub(i, i)
        local next_c = content:sub(i + 1, i + 1)

        if in_quotes then
            if c == '"' then
                if next_c == '"' then
                    table.insert(current_field, '"')
                    i = i + 2
                else
                    in_quotes = false
                    i = i + 1
                end
            elseif c == "\r" then
                if next_c == "\n" then
                    table.insert(current_field, "\n")
                    i = i + 2
                else
                    table.insert(current_field, "\n")
                    i = i + 1
                end
            elseif c == "\n" then
                table.insert(current_field, "\n")
                i = i + 1
            else
                table.insert(current_field, c)
                i = i + 1
            end
        else
            if c == '"' and is_field_all_whitespace() then
                current_field = {}
                in_quotes = true
                i = i + 1
            elseif c == "\t" then
                finalize_field()
                i = i + 1
            elseif c == "\r" then
                if next_c == "\n" then
                    i = i + 2
                else
                    i = i + 1
                end
                finalize_field()
                if #current_row > 0 or i <= len then
                    table.insert(rows, current_row)
                end
                current_row = {}
            elseif c == "\n" then
                i = i + 1
                finalize_field()
                if #current_row > 0 or i <= len then
                    table.insert(rows, current_row)
                end
                current_row = {}
            else
                table.insert(current_field, c)
                i = i + 1
            end
        end
    end

    if #current_field > 0 or #current_row > 0 then
        finalize_field()
        if #current_row > 0 then
            table.insert(rows, current_row)
        end
    end

    if #rows == 0 then
        vim.notify("No valid content in clipboard", vim.log.levels.WARN)
        return
    end

    local max_cols = 0
    for _, row in ipairs(rows) do
        if #row > max_cols then
            max_cols = #row
        end
    end

    for _, row in ipairs(rows) do
        while #row < max_cols do
            table.insert(row, "")
        end
    end

    local col_widths = {}
    for col = 1, max_cols do
        local max_len = 0
        for _, row in ipairs(rows) do
            local cell_text = row[col] or ""
            cell_text = cell_text:gsub("\n", "<br>")
            local len = vim.fn.strdisplaywidth(cell_text)
            if len > max_len then
                max_len = len
            end
        end
        col_widths[col] = math.max(max_len, 3)
    end

    local function pad_cell(text, width)
        local text_width = vim.fn.strdisplaywidth(text)
        local padding = width - text_width
        return " " .. text .. string.rep(" ", padding) .. " "
    end

    local md_lines = {}
    local function render_row(row_data)
        local cells = {}
        for col = 1, max_cols do
            local cell_text = (row_data[col] or ""):gsub("\n", "<br>")
            table.insert(cells, pad_cell(cell_text, col_widths[col]))
        end
        table.insert(md_lines, "|" .. table.concat(cells, "|") .. "|")
    end

    local header_cells = {}
    for col = 1, max_cols do
        table.insert(header_cells, pad_cell("", col_widths[col]))
    end
    table.insert(md_lines, "|" .. table.concat(header_cells, "|") .. "|")

    local sep_cells = {}
    for col = 1, max_cols do
        table.insert(sep_cells, " " .. string.rep("-", col_widths[col]) .. " ")
    end
    table.insert(md_lines, "|" .. table.concat(sep_cells, "|") .. "|")

    for i = 1, #rows do
        render_row(rows[i])
    end

    local bufnr = vim.api.nvim_get_current_buf()
    local cursor = vim.api.nvim_win_get_cursor(0)
    local row = cursor[1] - 1

    vim.api.nvim_buf_set_lines(bufnr, row, row, false, md_lines)
    vim.api.nvim_win_set_cursor(0, { row + #md_lines, 0 })
    vim.notify("Pasted " .. #rows .. " rows x " .. max_cols .. " cols as Markdown table")
end

vim.api.nvim_create_user_command("PasteAsMarkdownTable", paste_as_markdown_table, {
    desc = "Convert Excel clipboard content to Markdown table and paste",
})

local function copy_as_csv_table(opts)
    local start_line, end_line
    if opts and opts.line1 and opts.line2 then
        start_line = math.min(opts.line1, opts.line2) - 1
        end_line = math.max(opts.line1, opts.line2)
    else
        local start_pos = vim.fn.getpos("'<")
        local end_pos = vim.fn.getpos("'>")
        if start_pos[2] == 0 and end_pos[2] == 0 then
            vim.notify("Please select a markdown table in visual mode first", vim.log.levels.WARN)
            return
        end
        start_line = math.min(start_pos[2], end_pos[2]) - 1
        end_line = math.max(start_pos[2], end_pos[2])
    end

    if end_line <= start_line then
        vim.notify("Selection is empty", vim.log.levels.WARN)
        return
    end

    local lines = vim.api.nvim_buf_get_lines(0, start_line, end_line, false)

    local rows = {}
    local max_cols = 0
    for _, line in ipairs(lines) do
        local trimmed = line:gsub("^%s+", ""):gsub("%s+$", "")
        if trimmed == "" then
            goto continue
        end
        if not trimmed:match("^|.*|$") then
            goto continue
        end
        local inner = trimmed:sub(2, -2)
        local is_separator = true
        for cell in vim.gsplit(inner, "|", { plain = true }) do
            local cell_trimmed = cell:gsub("^%s+", ""):gsub("%s+$", "")
            if
                cell_trimmed ~= ""
                and not cell_trimmed:match("^%-+$")
                and not cell_trimmed:match("^:%-+%:?$")
                and not cell_trimmed:match("^%-+%:?$")
            then
                is_separator = false
                break
            end
        end
        if is_separator then
            goto continue
        end

        local cols = {}
        for cell in vim.gsplit(inner, "|", { plain = true }) do
            local cell_text = cell:gsub("^%s+", ""):gsub("%s+$", "")
            cell_text = cell_text:gsub("<br>", "\n")
            table.insert(cols, cell_text)
        end
        if #cols > max_cols then
            max_cols = #cols
        end
        table.insert(rows, cols)
        ::continue::
    end

    if #rows == 0 then
        vim.notify("No valid markdown table rows found in selection", vim.log.levels.WARN)
        return
    end

    local csv_lines = {}
    for _, row in ipairs(rows) do
        while #row < max_cols do
            table.insert(row, "")
        end
        local cells = {}
        for _, cell in ipairs(row) do
            if cell:find("\n") or cell:find(",") or cell:find('"') then
                local escaped = cell:gsub('"', '""')
                table.insert(cells, '"' .. escaped .. '"')
            else
                table.insert(cells, cell)
            end
        end
        table.insert(csv_lines, table.concat(cells, ","))
    end

    local content = table.concat(csv_lines, "\r\n")
    vim.fn.setreg("+", content)
    vim.notify("Copied " .. #rows .. " rows x " .. max_cols .. " cols as CSV table to clipboard")
end

vim.api.nvim_create_user_command("CopyAsCsvTable", copy_as_csv_table, {
    desc = "Convert selected markdown table to CSV format and copy to clipboard",
    range = true,
})

-- =================================================================================================
-- MY_NOTES
-- =================================================================================================
local ns_id = vim.api.nvim_create_namespace("box_outline")

-- Helper: Converts a target display column to the closest valid byte index.
-- It also returns the actual display column at that byte so we can pad missing spaces.
local function get_byte_idx_for_vcol(line_str, target_vcol)
    if target_vcol <= 0 then
        return 0, 0
    end
    if line_str == "" then
        return 0, 0
    end

    local current_vcol = 0
    local current_byte = 0
    local char_len = vim.fn.strchars(line_str)

    for i = 0, char_len - 1 do
        local char = vim.fn.strcharpart(line_str, i, 1)
        local w = vim.fn.strdisplaywidth(char, current_vcol)

        -- Stop if adding this char exceeds our target column
        if current_vcol + w > target_vcol then
            break
        end

        current_vcol = current_vcol + w
        current_byte = current_byte + #char
    end

    return current_byte, current_vcol
end

local function draw_virtual_box()
    -- Clear previous box overlays
    vim.api.nvim_buf_clear_namespace(0, ns_id, 0, -1)

    -- Get visual selection range (Lines)
    local srow = vim.fn.line("'<") - 1
    local erow = vim.fn.line("'>") - 1

    -- Get virtual/display columns (Solves virtualedit & tab issues)
    local vcol1 = vim.fn.virtcol("'<") - 1
    local vcol2 = vim.fn.virtcol("'>") - 1

    -- Normalize direction
    if srow > erow then
        srow, erow = erow, srow
    end
    local scol_v = math.min(vcol1, vcol2)
    local ecol_v = math.max(vcol1, vcol2)

    -- Prevent giant boxes if the user used `<C-v>$` to select to end of line
    if ecol_v > 1000 then
        local max_len = 0
        for r = srow, erow do
            local line = vim.api.nvim_buf_get_lines(0, r, r + 1, false)[1] or ""
            local len = vim.fn.strdisplaywidth(line)
            if len > max_len then
                max_len = len
            end
        end
        ecol_v = math.min(ecol_v, max_len + 1)
    end

    -- Extend boundaries by 1 in all directions
    srow = math.max(0, srow - 1)
    scol_v = math.max(0, scol_v - 1)
    ecol_v = ecol_v + 1

    -- Prevent exceeding buffer length (extmarks can't be placed on non-existent lines)
    local max_row = vim.api.nvim_buf_line_count(0) - 1
    erow = math.min(max_row, erow + 1)

    -- Create custom highlight for the border overlay
    vim.api.nvim_set_hl(0, "BoxBorderHL", { fg = "#7aa2f7", bold = true })

    local width = math.max(0, ecol_v - scol_v - 1)
    local top_border = "┌" .. string.rep("─", width) .. "┐"
    local bot_border = "└" .. string.rep("─", width) .. "┘"

    for row = srow, erow do
        local line_str = vim.api.nvim_buf_get_lines(0, row, row + 1, false)[1] or ""

        if row == srow then
            -- Top border overlay
            local b_idx, vcol = get_byte_idx_for_vcol(line_str, scol_v)
            local pad = string.rep(" ", scol_v - vcol)

            vim.api.nvim_buf_set_extmark(0, ns_id, row, b_idx, {
                virt_text = { { pad .. top_border, "BoxBorderHL" } },
                virt_text_pos = "overlay",
            })
        elseif row == erow then
            -- Bottom border overlay
            local b_idx, vcol = get_byte_idx_for_vcol(line_str, scol_v)
            local pad = string.rep(" ", scol_v - vcol)

            vim.api.nvim_buf_set_extmark(0, ns_id, row, b_idx, {
                virt_text = { { pad .. bot_border, "BoxBorderHL" } },
                virt_text_pos = "overlay",
            })
        else
            -- Side borders overlay
            local b_idx_left, vcol_left = get_byte_idx_for_vcol(line_str, scol_v)
            local b_idx_right, vcol_right = get_byte_idx_for_vcol(line_str, ecol_v)

            -- If both fall at the end of a short line, combine them into one overlay string
            if b_idx_left == b_idx_right then
                local pad = string.rep(" ", scol_v - vcol_left)
                local mid_pad = string.rep(" ", math.max(0, ecol_v - scol_v - 1))
                vim.api.nvim_buf_set_extmark(0, ns_id, row, b_idx_left, {
                    virt_text = { { pad .. "│" .. mid_pad .. "│", "BoxBorderHL" } },
                    virt_text_pos = "overlay",
                })
            else
                local pad_left = string.rep(" ", scol_v - vcol_left)
                vim.api.nvim_buf_set_extmark(0, ns_id, row, b_idx_left, {
                    virt_text = { { pad_left .. "│", "BoxBorderHL" } },
                    virt_text_pos = "overlay",
                })

                local pad_right = string.rep(" ", ecol_v - vcol_right)
                vim.api.nvim_buf_set_extmark(0, ns_id, row, b_idx_right, {
                    virt_text = { { pad_right .. "│", "BoxBorderHL" } },
                    virt_text_pos = "overlay",
                })
            end
        end
    end
end

-- Clear boxes command
local function clear_virtual_box()
    vim.api.nvim_buf_clear_namespace(0, ns_id, 0, -1)
end

-- Keymaps
vim.keymap.set("v", "<leader>o", function()
    -- Exit visual mode to save '< and '> marks
    vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "n", false)
    vim.schedule(draw_virtual_box)
end, { desc = "Outline block selection with virtual border" })

vim.keymap.set("n", "<leader>oc", clear_virtual_box, { desc = "Clear virtual border outline" })

" ---- All plugins here ----
call plug#begin()

" theme
Plug 'morhetz/gruvbox'

" layouts
Plug 'vim-airline/vim-airline'

" git related
Plug 'airblade/vim-gitgutter'
Plug 'tpope/vim-fugitive'

" format and etc.
Plug 'editorconfig/editorconfig-vim'
Plug 'ntpeters/vim-better-whitespace'

" Neoformat format code
Plug 'sbdchd/neoformat'

" common code editing
Plug 'tpope/vim-surround'
Plug 'tomtom/tcomment_vim'

" file explorer
Plug 'preservim/nerdtree'
Plug 'Xuyuanp/nerdtree-git-plugin'

" fuzzy finder
" fzf#install() fetches a recent fzf into ~/.vim/plugged/fzf/bin, because
" distro packages can be older than the plugin's minimum required version.
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'

" copy/paste with system clipboard
Plug 'ojroques/vim-oscyank', {'branch': 'main'}

" coc.nvim: disabled by default, enable with VIM_COC=1 (e.g. `vimc` alias)
if $VIM_COC ==# '1'
    Plug 'neoclide/coc.nvim', {'branch': 'release'}
endif

" ---- Extra file syntax highlighting ----
" c++ files
Plug 'bfrg/vim-cpp-modern'
" dart files
Plug 'dart-lang/dart-vim-plugin'
" log file
Plug 'mtdl9/vim-log-highlighting'
" pbxproj
Plug 'cfdrake/vim-pbxproj'
" ---- end of Extra file syntax highlighting ----

call plug#end()
" ---- end of All plugins here ----

" ---- Common settings ----
let mapleader=';'
let c_no_curly_error=1
let g:tex_conceal=''
set maxmempattern=2000000
set mouse=
set re=0
" Vim maps terminfo Cs (cursor colour) to t_Cs instead of the undercurl
" capability, and tmux-256color has no Smulx anyway. Set the standard curly
" underline sequence directly so coc/undercurl highlights are drawn.
if !has('gui_running')
    let &t_Cs = "\e[4:3m"
    let &t_Ce = "\e[4:0m"
endif
set nu
set ignorecase
set smartcase
set noshowmode
set showtabline=0
set updatetime=666
set hlsearch
set linebreak
set breakindent
set breakindentopt=shift:8
set nobackup
set nowritebackup
set noswapfile
set signcolumn=yes
set cursorline
" about how to turn auto indent off
set autoindent
set nocindent
" the following line turn off the auto add comment on new line
autocmd FileType * setlocal formatoptions-=c formatoptions-=r formatoptions-=o formatoptions+=mM
" limit the auto-complete entries
set complete=.,w,b,u,t
" ---- Common shortcuts ----
set cmdheight=1
noremap K :on<CR>
noremap * :keepjumps normal! mi*`i<CR>
noremap <leader>n :noh<CR>
vnoremap <leader>c "*y
" ---- end of Common settings ----

" ---- Markdown file settings ----
autocmd FileType markdown set breakat=
autocmd FileType markdown set nobreakindent
" ---- end of Markdown file settings ----

" ---- ejs to html ----
au BufNewFile,BufRead *.ejs set filetype=html
" ---- end of ejs to html ----

" ---- Windows settings ----
if has('win32')
    set guifont=Consolas:h12
    au GUIEnter * simalt ~x
elseif has('mac')
    set guifont=Menlo:h15
endif
set go-=T
set go-=r
set go-=L
set go-=m
" ---- end of Windows settings ----

" ---- Color scheme ----
set t_Co=256
set t_ut=
set background=dark
let g:gruvbox_bold=1
let g:gruvbox_italic=1
let g:gruvbox_contrast_dark='medium'
silent! colorscheme gruvbox
hi! link Error Normal
hi! link SignColumn LineNr
hi! Visual cterm=None
" ---- end of Color scheme ----

" ---- Airline ----
let g:airline_symbols_ascii=1
let g:airline_powerline_fonts=0
" ---- end of Airline ----

" ---- Editorconfig settings ----
let g:EditorConfig_preserve_formatoptions=1
let g:EditorConfig_max_line_indicator='fill'
" ---- end of Editorconfig settings ----

" ---- StripWhitespaces settings ----
noremap <leader>x :StripWhitespace<CR>
" ---- end of StripWhitespaces settings ----

" ---- Format settings ----
noremap <leader>i :Neoformat<CR>
let g:neoformat_rust_rustfmt = {
    \ 'exe': 'rustfmt',
    \ 'args': ['--edition=2024'],
    \ 'replace': 1
    \ }
let g:neoformat_enabled_rust = ['rustfmt']
" ---- end of Format settings ----

" ---- Json settings ----
let g:vim_json_conceal=0
" ---- end of Json settings ----

" ---- Switch to next window ----
noremap <leader>w <C-W>w
noremap <leader>W <C-W>W
noremap <leader><leader> <C-W>w
" ---- end of Switch

" ---- File explorer shortcuts ----
let g:netrw_banner=0
noremap <leader>s :sp<CR>
noremap <leader>v :vs<CR>
" ---- end of File explorer shortcuts ----

" ---- NERDTree ----
let g:NERDTreeShowHidden=1
let g:NERDTreeWinSize=35
let g:NERDTreeMinimalUI=1
let g:NERDTreeIgnore=['\.git$', '\.DS_Store$', '__pycache__$']
" open directory paths in NERDTree instead of netrw
let g:NERDTreeHijackNetrw=1
" close the tree when it is the last remaining window
autocmd BufEnter * if winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | quit | endif
" Put the tree back where it starts: far left, full height, initial width.
" Needed after the layout changed (e.g. the tree became the only window or
" ended up stacked instead of a left column).
function! s:RestoreNerdTreeLayout() abort
    for l:win in getwininfo()
        if s:IsNerdTreeBuf(l:win.bufnr)
            execute win_id2win(l:win.winid) . 'wincmd w'
            if winnr('$') > 1
                wincmd H
                execute 'vertical resize ' . g:NERDTreeWinSize
            endif
            return
        endif
    endfor
endfunction

" <C-J> toggles the tree: close it if open, otherwise reveal the current file
" in it, or just open it when no file is being edited.
function! s:ToggleNerdTree() abort
    if !empty(expand('%')) && &buftype ==# ''
        NERDTreeFind
    else
        NERDTreeToggle
    endif
    call s:RestoreNerdTreeLayout()
endfunction
nnoremap <C-J> :call <SID>ToggleNerdTree()<CR>

" show git status of each file in the tree (nerdtree-git-plugin)
let g:NERDTreeGitStatusShowIgnored=0
let g:NERDTreeGitStatusShowClean=0
let g:NERDTreeGitStatusUseNerdFonts=0
let g:NERDTreeGitStatusIndicatorMapCustom={
    \ 'Modified': 'M',
    \ 'Staged': 'S',
    \ 'Untracked': 'U',
    \ 'Renamed': 'R',
    \ 'Unmerged': '!',
    \ 'Deleted': 'D',
    \ 'Unknown': '?',
    \ 'Ignored': 'I',
    \ 'Dirty': '*',
    \ 'Clean': '-',
    \ }
" ---- end of NERDTree ----

" ---- Quickfix settings ----
noremap <leader>j :cnext<CR>
noremap <leader>k :cprev<CR>
function! ToggleQuickFix()
    if empty(filter(getwininfo(), 'v:val.quickfix'))
        copen
    else
        cclose
    endif
endfunction
noremap <leader>q :call ToggleQuickFix()<CR>
" ensure the quickfix use full width
autocmd FileType qf if (getwininfo(win_getid())[0].loclist != 1) | wincmd J | endif
" ---- end of Quickfix settings ----

" ---- Git related settings ----
let s:save_winid = 0

function! s:IsFugitiveBuf(winid)
    let l:buf = winbufnr(a:winid)
    let l:filetype = getbufvar(l:buf, '&filetype')
    return l:filetype ==# 'fugitive' || l:filetype ==# 'gitcommit'
endfunction

function! s:OpenFugitiveStatus()
    let l:winid = win_getid()
    if !s:IsFugitiveBuf(l:winid)
        let s:save_winid = l:winid
    endif
    Git
endfunction

function! s:CloseFugitiveStatus()
    let l:do_restore = 0
    let l:curr_winid = win_getid()
    for l:winid in range(1, winnr('$'))
        let l:win_id = win_getid(l:winid)
        if s:IsFugitiveBuf(l:win_id)
            if l:curr_winid == l:win_id
                let l:do_restore = 1
            endif
            execute l:winid . 'wincmd c'
        endif
    endfor
    if l:do_restore && s:save_winid != 0 && win_id2win(s:save_winid) != 0
        execute win_id2win(s:save_winid) . 'wincmd w'
    endif
endfunction

nnoremap <C-g> :call <SID>OpenFugitiveStatus()<CR>
nnoremap <C-h> :call <SID>CloseFugitiveStatus()<CR>
" ---- end of Git related settings ----

" ---- Search with fzf + ripgrep ----
" <C-p>: pick a file from the current directory (respecting .gitignore,
"        including hidden files such as .gitignore itself).
" <leader>f: prompt for a pattern (regex), pick matches, load them into the
"            quickfix list and open it.
" <leader>l: same, using the word under the cursor as a fixed string.
" Tab toggles selection, ctrl-a selects all, ctrl-d deselects all,
" ctrl-t toggles all, Enter accepts, Esc cancels.
" fzf runs inside a Vim terminal buffer (fzf#run), so its UI and keyboard
" input both belong to the real terminal; do not run it with system().
function! s:FzfFiles() abort
    if !executable('fzf') || !executable('rg')
        echohl ErrorMsg
        echomsg 'FzfFiles: requires fzf and rg'
        echohl None
        return
    endif

    call fzf#run(fzf#wrap({
        \ 'source': 'rg --files --hidden -g "!.git"',
        \ 'sink': function('s:OpenFile'),
        \ 'options': ['--scheme=path', '--prompt', 'Files> '],
        \ }))
endfunction

function! s:IsNerdTreeBuf(bufnr) abort
    return !empty(getbufvar(a:bufnr, 'NERDTree'))
        \ || getbufvar(a:bufnr, '&filetype') ==# 'nerdtree'
endfunction

" Open the picked file without replacing NERDTree: when the tree is the
" current window, go to another usable window, or split when there is none.
function! s:OpenFile(file) abort
    if s:IsNerdTreeBuf(bufnr('%'))
        let l:target = 0
        for l:win in getwininfo()
            if l:win.bufnr != bufnr('%')
                \ && getbufvar(l:win.bufnr, '&buftype') ==# ''
                \ && !s:IsNerdTreeBuf(l:win.bufnr)
                let l:target = l:win.winid
                break
            endif
        endfor
        if l:target != 0
            call win_gotoid(l:target)
        else
            split
        endif
    endif
    execute 'edit ' . fnameescape(a:file)
endfunction

function! s:FzfRgSink(query, lines) abort
    let l:items = []
    for l:line in a:lines
        let l:m = matchlist(l:line, '^\(.\{-}\):\(\d\+\):\(\d\+\):\(.*\)$')
        if !empty(l:m)
            call add(l:items, {
                \ 'filename': l:m[1],
                \ 'lnum': str2nr(l:m[2]),
                \ 'col': str2nr(l:m[3]),
                \ 'text': l:m[4],
                \ })
        endif
    endfor

    if empty(l:items)
        return
    endif

    call setqflist([], ' ', {'title': 'rg: ' . a:query, 'items': l:items})
    copen
endfunction

function! s:FzfRg(query, ...) abort
    let l:query = a:query
    if empty(l:query)
        return
    endif
    if !executable('fzf') || !executable('rg')
        echohl ErrorMsg
        echomsg 'FzfRg: requires fzf and rg'
        echohl None
        return
    endif

    let l:flags = a:0 && a:1 ? '--fixed-strings' : ''
    let l:cmd = printf(
        \ 'rg --column --line-number --no-heading --color=never --smart-case %s -- %s',
        \ l:flags, shellescape(l:query))

    call fzf#run(fzf#wrap({
        \ 'source': l:cmd,
        \ 'sink*': function('s:FzfRgSink', [l:query]),
        \ 'options': ['--multi', '--delimiter', ':', '--nth', '4..',
        \             '--prompt', 'Rg> ',
        \             '--bind', 'ctrl-a:select-all,ctrl-d:deselect-all,ctrl-t:toggle-all'],
        \ }))
endfunction

nnoremap <C-p> :call <SID>FzfFiles()<CR>
nnoremap <leader>f :call <SID>FzfRg(input('Search: '))<CR>
nnoremap <leader>l :call <SID>FzfRg(expand('<cword>'), 1)<CR>
" ---- end of Search with fzf + ripgrep ----

" 每次 yank 后自动复制到本地系统剪切板
augroup osc_yank
    autocmd!
    autocmd TextYankPost *
        \ if v:event.operator ==# 'y' && exists('*OSCYankRegister') |
        \ call OSCYankRegister('"') |
        \ endif
augroup END

" ---- Symbols (always shown in an fzf window; coc data or ctags fallback) ----
function! s:ShowSymbolFzf(items, prompt) abort
    call fzf#run(fzf#wrap({
        \ 'source': a:items,
        \ 'sink': function('s:OpenTag'),
        \ 'options': ['--delimiter', '\t', '--with-nth', '1', '--prompt', a:prompt],
        \ }))
endfunction

function! s:CocDocumentSymbols() abort
    let l:file = expand('%:p')
    let l:items = []
    for l:item in CocAction('documentSymbols')
        let l:name = get(l:item, 'text', '')
        if empty(l:name)
            continue
        endif
        let l:lnum = get(l:item, 'lnum', 0)
        let l:display = printf('%-10s %s%s  %s:%d', get(l:item, 'kind', ''),
            \ repeat('  ', get(l:item, 'level', 0)), l:name,
            \ fnamemodify(l:file, ':~:.'), l:lnum)
        call add(l:items, l:display . "\t" . l:file . "\t" . l:lnum)
    endfor
    return l:items
endfunction

function! s:CocWorkspaceSymbols() abort
    let l:kinds = ['File', 'Module', 'Namespace', 'Package', 'Class', 'Method',
        \ 'Property', 'Field', 'Constructor', 'Enum', 'Interface', 'Function',
        \ 'Variable', 'Constant', 'String', 'Number', 'Boolean', 'Array',
        \ 'Object', 'Key', 'Null', 'EnumMember', 'Struct', 'Event', 'Operator',
        \ 'TypeParameter']
    let l:items = []
    for l:sym in CocAction('getWorkspaceSymbols', '')
        let l:loc = get(l:sym, 'location', {})
        let l:uri = get(l:loc, 'uri', '')
        let l:name = get(l:sym, 'name', '')
        if empty(l:uri) || empty(l:name)
            continue
        endif
        let l:path = uri_decode(strpart(l:uri, 7))
        let l:lnum = get(get(get(l:loc, 'range', {}), 'start', {}), 'line', 0) + 1
        let l:idx = get(l:sym, 'kind', 0) - 1
        let l:kind = l:idx >= 0 && l:idx < len(l:kinds) ? l:kinds[l:idx] : ''
        let l:display = printf('%-10s %s  %s:%d', l:kind, l:name,
            \ fnamemodify(l:path, ':~:.'), l:lnum)
        call add(l:items, l:display . "\t" . l:path . "\t" . l:lnum)
    endfor
    return l:items
endfunction

function! s:ListSymbols(workspace) abort
    if !executable('fzf')
        echohl ErrorMsg
        echomsg 'Symbols: requires fzf'
        echohl None
        return
    endif

    let l:items = []
    if exists(':CocList') == 2
        try
            let l:items = a:workspace ? s:CocWorkspaceSymbols() : s:CocDocumentSymbols()
        catch
            let l:items = []
        endtry
    endif
    if !empty(l:items)
        call s:ShowSymbolFzf(l:items, a:workspace ? 'Workspace Symbols> ' : 'Symbols> ')
        return
    endif
    call s:CtagsSymbols(a:workspace)
endfunction

function! s:CtagsExecutable() abort
    if exists('s:ctags_exe')
        return s:ctags_exe
    endif
    let s:ctags_exe = ''
    for l:exe in [exepath('ctags'), '/opt/homebrew/bin/ctags', '/usr/local/bin/ctags']
        if !empty(l:exe) && executable(l:exe)
            \ && system(l:exe . ' --version') =~# 'Universal Ctags'
            let s:ctags_exe = l:exe
            break
        endif
    endfor
    return s:ctags_exe
endfunction

function! s:ParseCtags(lines) abort
    let l:items = []
    for l:line in a:lines
        if l:line !~# '^{'
            continue
        endif
        try
            let l:tag = json_decode(l:line)
        catch
            continue
        endtry
        if get(l:tag, '_type', '') !=# 'tag' || empty(get(l:tag, 'name', ''))
            continue
        endif
        let l:path = get(l:tag, 'path', '')
        let l:line_no = get(l:tag, 'line', 0)
        let l:kind = get(l:tag, 'kind', '')
        let l:display = printf('%-10s %s  %s:%d', l:kind, l:tag.name,
            \ fnamemodify(l:path, ':~:.'), l:line_no)
        call add(l:items, l:display . "\t" . l:path . "\t" . l:line_no)
    endfor
    return l:items
endfunction

function! s:OpenTag(item) abort
    let l:parts = split(a:item, "\t", 1)
    if len(l:parts) < 3 || !filereadable(l:parts[1])
        return
    endif
    call s:OpenFile(l:parts[1])
    let l:line = str2nr(l:parts[2])
    if l:line > 0
        execute l:line
        normal! zz
    endif
endfunction

function! s:CtagsSymbols(workspace) abort
    let l:ctags = s:CtagsExecutable()
    if empty(l:ctags)
        echohl ErrorMsg
        echomsg 'Symbols: requires Universal Ctags (brew install universal-ctags)'
        echohl None
        return
    endif

    if a:workspace
        if !executable('rg')
            echohl ErrorMsg
            echomsg 'Symbols: requires rg'
            echohl None
            return
        endif
        let l:cmd = printf('rg --files --hidden -g "!.git" | %s --output-format=json --fields=+n --sort=no -f - -L - 2>/dev/null',
            \ shellescape(l:ctags))
    else
        let l:file = expand('%:p')
        if empty(l:file) || !filereadable(l:file)
            return
        endif
        let l:cmd = printf('%s --output-format=json --fields=+n --sort=no -f - %s 2>/dev/null',
            \ shellescape(l:ctags), shellescape(l:file))
    endif

    let l:items = s:ParseCtags(systemlist(l:cmd))
    if empty(l:items)
        echohl WarningMsg
        echomsg 'Symbols: no symbols found'
        echohl None
        return
    endif
    call s:ShowSymbolFzf(l:items, a:workspace ? 'Workspace Symbols> ' : 'Symbols> ')
endfunction

nnoremap <silent> <leader>g :call <SID>ListSymbols(0)<CR>
nnoremap <silent> <leader>G :call <SID>ListSymbols(1)<CR>
" ---- end of Symbols ----

" ---- Symbol info under cursor (gh) ----
" gh shows detailed information about the symbol under the cursor.
" With coc.nvim it asks the language server for hover documentation; without
" it falls back to Universal Ctags (current file first, then 'tags' files) and
" shows the definition source around the tag.
function! s:PopupInfoFilter(winid, key) abort
    if a:key ==# 'q' || a:key ==# "\<Esc>" || a:key ==# "\<C-c>"
        call popup_close(a:winid)
        return 1
    endif
    return 0
endfunction

function! s:ShowSymbolInfoWindow(lines, title) abort
    let l:width = 0
    for l:line in a:lines
        let l:width = max([l:width, strdisplaywidth(l:line)])
    endfor
    let l:width = min([max([l:width + 2, 20]), max([&columns - 4, 10])])
    let l:height = min([max([len(a:lines), 1]), max([&lines - 4, 1])])

    if has('nvim')
        let l:buf = nvim_create_buf(v:false, v:true)
        call nvim_buf_set_lines(l:buf, 0, -1, v:false, a:lines)
        let l:row = screenrow()
        if l:row + l:height + 2 > &lines
            let l:row = max([0, screenrow() - l:height - 2])
        endif
        let l:col = max([0, min([screencol() - 1, &columns - l:width - 1])])
        let l:win = nvim_open_win(l:buf, v:true, {
            \ 'relative': 'editor',
            \ 'row': l:row,
            \ 'col': l:col,
            \ 'width': l:width,
            \ 'height': l:height,
            \ 'style': 'minimal',
            \ 'border': 'rounded',
            \ 'title': ' ' . a:title . ' ',
            \ })
        call nvim_win_set_option(l:win, 'modifiable', v:false)
        call nvim_win_set_option(l:win, 'wrap', v:false)
        call nvim_win_set_option(l:win, 'cursorline', v:true)
        setlocal buftype=nofile bufhidden=wipe noswapfile nobuflisted nonumber norelativenumber
        nnoremap <buffer> <silent> q :close<CR>
        nnoremap <buffer> <silent> <Esc> :close<CR>
        nnoremap <buffer> <silent> <C-c> :close<CR>
    elseif exists('*popup_create')
        call popup_create(a:lines, {
            \ 'pos': 'cursor',
            \ 'padding': [0, 1, 0, 1],
            \ 'border': [],
            \ 'borderchars': ['─', '│', '─', '│', '┌', '┐', '┘', '└'],
            \ 'title': ' ' . a:title . ' ',
            \ 'maxwidth': &columns - 4,
            \ 'maxheight': &lines - 4,
            \ 'cursorline': 1,
            \ 'mapping': 0,
            \ 'filter': function('s:PopupInfoFilter'),
            \ })
    else
        silent botright new
        setlocal buftype=nofile bufhidden=wipe noswapfile nobuflisted
        call setline(1, a:lines)
        setlocal nomodifiable
        nnoremap <buffer> <silent> q :close<CR>
        nnoremap <buffer> <silent> <Esc> :close<CR>
    endif
endfunction

function! s:TagInfoLines(tag, index) abort
    let l:lines = []
    if a:index > 1
        call add(l:lines, '')
        call add(l:lines, printf('#%d  %s', a:index, get(a:tag, 'name', '')))
    endif
    for l:field in ['kind', 'name', 'path', 'line', 'signature', 'typeref',
        \ 'scope', 'scopeKind', 'access', 'inherits']
        let l:value = get(a:tag, l:field, '')
        if !empty(l:value)
            let l:label = l:field ==# 'path' ? 'file' : l:field
            call add(l:lines, printf('%-9s : %s', l:label, l:value))
        endif
    endfor
    let l:path = get(a:tag, 'path', '')
    let l:lnum = get(a:tag, 'line', 0)
    if l:lnum > 0 && filereadable(l:path)
        let l:from = max([1, l:lnum - 2])
        let l:to = l:lnum + 3
        let l:source = readfile(l:path, '', l:to)
        call add(l:lines, 'definition:')
        for l:i in range(l:from, min([l:to, len(l:source)]))
            let l:text = substitute(l:source[l:i - 1], "\t", '    ', 'g')
            call add(l:lines, printf('%s%4d | %s',
                \ l:i == l:lnum ? '>' : ' ', l:i, l:text))
        endfor
    endif
    return l:lines
endfunction

function! s:CtagsSymbolInfo(word) abort
    let l:tags = []
    let l:ctags = s:CtagsExecutable()
    let l:file = expand('%:p')
    if !empty(l:ctags) && !empty(l:file) && filereadable(l:file)
        let l:cmd = printf('%s --output-format=json --fields=+nKSafstp --kinds-C=+p --kinds-C++=+p --sort=no -f - %s 2>/dev/null',
            \ shellescape(l:ctags), shellescape(l:file))
        for l:line in systemlist(l:cmd)
            if l:line !~# '^{'
                continue
            endif
            try
                let l:tag = json_decode(l:line)
            catch
                continue
            endtry
            if get(l:tag, '_type', '') ==# 'tag'
                \ && get(l:tag, 'name', '') ==# a:word
                call add(l:tags, l:tag)
            endif
        endfor
    endif

    if empty(l:tags)
        for l:item in taglist('^' . escape(a:word, '\.*$^~[]') . '$')
            call add(l:tags, {
                \ 'name': get(l:item, 'name', a:word),
                \ 'path': get(l:item, 'filename', ''),
                \ 'line': str2nr(get(l:item, 'line', get(l:item, 'lnum', 0))),
                \ 'kind': get(l:item, 'kind', ''),
                \ 'signature': get(l:item, 'signature', ''),
                \ 'typeref': get(l:item, 'typeref', ''),
                \ 'scope': get(l:item, 'scope', ''),
                \ 'scopeKind': get(l:item, 'scopeKind', ''),
                \ 'access': get(l:item, 'access', ''),
                \ })
        endfor
    endif

    if empty(l:tags)
        echohl WarningMsg
        echomsg 'gh: no symbol info found for ' . a:word
        echohl None
        return
    endif

    let l:lines = []
    let l:shown = 0
    for l:tag in l:tags
        if l:shown >= 5
            call add(l:lines, '')
            call add(l:lines, printf('... and %d more match(es)', len(l:tags) - l:shown))
            break
        endif
        let l:shown += 1
        call extend(l:lines, s:TagInfoLines(l:tag, l:shown))
    endfor
    call s:ShowSymbolInfoWindow(l:lines, 'gh: ' . a:word)
endfunction

function! s:SymbolInfo() abort
    let l:word = expand('<cword>')
    if empty(l:word)
        echohl WarningMsg
        echomsg 'gh: no symbol under cursor'
        echohl None
        return
    endif
    if get(g:, 'coc_service_initialized', 0) && exists('*CocHasProvider')
        try
            if CocHasProvider('hover')
                call CocActionAsync('doHover')
                return
            endif
        catch
        endtry
    endif
    call s:CtagsSymbolInfo(l:word)
endfunction

nnoremap <silent> gh :call <SID>SymbolInfo()<CR>
" ---- end of Symbol info under cursor ----

" ---- ctags ----
" Find tags files from the current file's directory upwards, and in cwd.
set tags=./tags;,tags
" ---- end of ctags ----

" ---- coc.nvim (only when VIM_COC=1) ----
if $VIM_COC ==# '1'
    set hidden
    set updatetime=300
    set shortmess+=c

    " Tab: trigger completion at line start or after whitespace, otherwise
    " accept/select next item when the popup is visible. S-Tab selects the
    " previous item. Enter confirms the selected item and runs coc#on_enter().
    function! s:CheckBackspace() abort
        let l:col = col('.') - 1
        return !l:col || getline('.')[l:col - 1] =~# '\s'
    endfunction
    inoremap <silent><expr> <TAB> coc#pum#visible() ? coc#pum#next(1) : <SID>CheckBackspace() ? "\<TAB>" : coc#refresh()
    inoremap <silent><expr> <S-TAB> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"
    inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm() : "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"

    " Navigation and refactoring
    nnoremap <silent> gd <Plug>(coc-definition)
    nnoremap <silent> gy <Plug>(coc-type-definition)
    nnoremap <silent> gi <Plug>(coc-implementation)
    nnoremap <silent> gr <Plug>(coc-references)
    nnoremap <silent> [d <Plug>(coc-diagnostic-prev)
    nnoremap <silent> ]d <Plug>(coc-diagnostic-next)
    nmap <silent> <leader>rn <Plug>(coc-rename)
    nmap <silent> <leader>a <Plug>(coc-codeaction-cursor)
    nmap <silent> <leader>d <Plug>(coc-diagnostic-info)

    " Extensions to install automatically on startup, e.g.
    " let g:coc_global_extensions = ['coc-tsserver', 'coc-json']

    " Highlight symbol under cursor on CursorHold
    autocmd CursorHold * silent call CocActionAsync('highlight')
endif
" ---- end of coc.nvim ----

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

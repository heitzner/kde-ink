set nocompatible
filetype plugin indent on
syntax enable

set background=light
if has('termguicolors')
  set termguicolors
endif

set number
set signcolumn=no
set tabstop=4
set shiftwidth=4
set expandtab
set smartindent
set cindent
set nowrap
set scrolloff=4
set splitright
set splitbelow
set hidden
set backspace=indent,eol,start

set incsearch
set hlsearch
set ignorecase
set smartcase
set wildmenu
set wildmode=longest:full,full

set laststatus=2
set noshowmode
set ruler
set fillchars=vert:│,stl:\ ,stlnc:\ 
set list
set listchars=tab:│\ ,trail:·,nbsp:␣

let g:netrw_banner = 0
let g:netrw_liststyle = 3
let g:netrw_browse_split = 0
let g:netrw_altv = 1
let g:netrw_winsize = 22

nnoremap <C-b> :Lexplore<CR>

if !has('nvim')
  let &t_SI = "\e[6 q"
  let &t_SR = "\e[4 q"
  let &t_EI = "\e[2 q"
endif

function! ModeLabel() abort
  let l:m = mode()
  if l:m ==# 'n'
    return 'NORMAL'
  elseif l:m ==# 'i'
    return 'INSERT'
  elseif l:m ==# 'v'
    return 'VISUAL'
  elseif l:m ==# 'V'
    return 'V-LINE'
  elseif l:m ==# "\<C-v>"
    return 'V-BLOCK'
  elseif l:m ==# 'R'
    return 'REPLACE'
  elseif l:m ==# 'c'
    return 'COMMAND'
  elseif l:m ==# 't'
    return 'TERMINAL'
  endif
  return toupper(l:m)
endfunction

function! UpdateModeHighlight() abort
  if mode() ==# 'n'
    hi ModeBadge guifg=#000000 guibg=#ffffff gui=bold,underline ctermfg=0 ctermbg=NONE cterm=bold,underline
  else
    hi ModeBadge guifg=#ffffff guibg=#000000 gui=bold ctermfg=15 ctermbg=0 cterm=bold
  endif
endfunction

function! ApplyLightCTheme() abort
  hi clear
  if exists('syntax_on')
    syntax reset
  endif

  hi Normal       guifg=#000000 guibg=#ffffff ctermfg=0   ctermbg=NONE
  hi EndOfBuffer  guifg=#ffffff guibg=#ffffff ctermfg=15  ctermbg=NONE
  hi NonText      guifg=#b0b0b0 guibg=#ffffff ctermfg=248 ctermbg=NONE
  hi SpecialKey   guifg=#b0b0b0 guibg=#ffffff ctermfg=248 ctermbg=NONE
  hi Whitespace   guifg=#d0d0d0 guibg=#ffffff ctermfg=252 ctermbg=NONE

  hi Comment      guifg=#595959 guibg=#ffffff gui=italic ctermfg=240 ctermbg=NONE cterm=italic
  hi PreProc      guifg=#6a1b9a guibg=#ffffff gui=bold   ctermfg=54  ctermbg=NONE cterm=bold
  hi Type         guifg=#005cc5 guibg=#ffffff gui=bold   ctermfg=26  ctermbg=NONE cterm=bold
  hi Statement    guifg=#6a1b9a guibg=#ffffff gui=bold   ctermfg=54  ctermbg=NONE cterm=bold
  hi Function     guifg=#002b5c guibg=#ffffff gui=bold   ctermfg=17  ctermbg=NONE cterm=bold
  hi Identifier   guifg=#000000 guibg=#ffffff gui=NONE   ctermfg=0   ctermbg=NONE cterm=NONE
  hi String       guifg=#991b1b guibg=#ffffff gui=NONE   ctermfg=88  ctermbg=NONE cterm=NONE
  hi Character    guifg=#991b1b guibg=#ffffff gui=NONE   ctermfg=88  ctermbg=NONE cterm=NONE
  hi Special      guifg=#b45309 guibg=#ffffff gui=bold   ctermfg=130 ctermbg=NONE cterm=bold
  hi Number       guifg=#116329 guibg=#ffffff gui=bold   ctermfg=22  ctermbg=NONE cterm=bold
  hi Constant     guifg=#116329 guibg=#ffffff gui=bold   ctermfg=22  ctermbg=NONE cterm=bold
  hi Operator     guifg=#000000 guibg=#ffffff gui=NONE   ctermfg=0   ctermbg=NONE cterm=NONE

  hi Visual       guifg=#ffffff guibg=#000000 gui=NONE      ctermfg=15 ctermbg=0 cterm=NONE
  hi Search       guifg=#ffffff guibg=#000000 gui=bold      ctermfg=15 ctermbg=0 cterm=bold
  hi IncSearch    guifg=#ffffff guibg=#000000 gui=bold      ctermfg=15 ctermbg=0 cterm=bold
  hi MatchParen   guifg=#ffffff guibg=#000000 gui=bold      ctermfg=15 ctermbg=0 cterm=bold

  hi StatusLine   guifg=#000000 guibg=#ffffff gui=underline ctermfg=0 ctermbg=NONE cterm=underline
  hi StatusLineNC guifg=#000000 guibg=#ffffff gui=underline ctermfg=0 ctermbg=NONE cterm=underline
  hi VertSplit    guifg=#000000 guibg=#ffffff gui=NONE      ctermfg=0 ctermbg=NONE cterm=NONE
  hi LineNr       guifg=#666666 guibg=#ffffff gui=NONE      ctermfg=242 ctermbg=NONE cterm=NONE
  hi CursorLineNr guifg=#000000 guibg=#ffffff gui=bold      ctermfg=0 ctermbg=NONE cterm=bold

  hi Directory     guifg=#000000 guibg=#ffffff gui=bold ctermfg=0   ctermbg=NONE cterm=bold
  hi netrwDir      guifg=#000000 guibg=#ffffff gui=bold ctermfg=0   ctermbg=NONE cterm=bold
  hi netrwClassify guifg=#666666 guibg=#ffffff gui=NONE ctermfg=242 ctermbg=NONE cterm=NONE
  hi netrwTreeBar  guifg=#b0b0b0 guibg=#ffffff gui=NONE ctermfg=248 ctermbg=NONE cterm=NONE
  hi netrwExe      guifg=#000000 guibg=#ffffff gui=NONE ctermfg=0   ctermbg=NONE cterm=NONE
  hi netrwMarkFile guifg=#ffffff guibg=#000000 gui=bold ctermfg=15  ctermbg=0    cterm=bold

  hi Pmenu        guifg=#000000 guibg=#ffffff gui=NONE      ctermfg=0  ctermbg=15
  hi PmenuSel     guifg=#ffffff guibg=#000000 gui=bold      ctermfg=15 ctermbg=0 cterm=bold
  hi Error        guifg=#ffffff guibg=#991b1b gui=bold      ctermfg=15 ctermbg=88 cterm=bold
  hi ErrorMsg     guifg=#ffffff guibg=#991b1b gui=bold      ctermfg=15 ctermbg=88 cterm=bold
  hi WarningMsg   guifg=#b45309 guibg=#ffffff gui=bold      ctermfg=130 ctermbg=NONE cterm=bold

  call UpdateModeHighlight()
endfunction

set statusline=%#ModeBadge#\ %{ModeLabel()}\ %#StatusLine#\ %f%m%r%=%y\ \ %l:%c\ %*

augroup ModeBadgeSync
  autocmd!
  autocmd ModeChanged * call UpdateModeHighlight() | redrawstatus
augroup END

augroup LightCTheme
  autocmd!
  autocmd ColorScheme * call ApplyLightCTheme()
  autocmd FileType c syntax match cCustomFunc "\<\h\w*\>\s*("me=e-1
  autocmd FileType c hi link cCustomFunc Function
  autocmd FileType netrw setlocal nonumber nolist
augroup END

call ApplyLightCTheme()

if has('gui_running')
  set guioptions=
  set guifont=ProFontIIxNerdFontMono\ 11
  set lines=32 columns=90
endif

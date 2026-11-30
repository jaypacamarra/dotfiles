" So find searches files recursively
set path+=**

" Display all matching files when we tab complete
set wildmenu

" Completion settings
set completeopt=menu,menuone,popup,noselect
set previewpopup=height:10,width:60

" There are certain files that we would never want to edit with Vim.
" Wildmenu will ignore files with these extensions.
set wildignore=*.docx,*.jpg,*.png,*.gif,*.pdf,*.pyc,*.exe,*.flv,*.img,*.xlsx

" highlight search query as you type
set incsearch

" Disable compatibility with vi which can cause unexpected issues.
set nocompatible

" indent configuration
set noai
set nosi

" Enable Omni-completion
set omnifunc=syntaxcomplete#Complete

" Load an indent file for the detected file type.
filetype indent on

" Turn on ruler so we can see curson column
set ruler

" Turn syntax highlighting on.
syntax on

" Enable persistent undo
set undofile
set undodir=~/.vim/undo
if !isdirectory($HOME . '/.vim/undo')
  call mkdir($HOME . '/.vim/undo', 'p')
endif

" Turn off modeline
set nomodeline

" Disable wrap
set nowrap

" Set relative numbers on
set number
set relativenumber

" Set tab rules
set tabstop=8

" Message color customization
hi Error ctermfg=black ctermbg=red cterm=bold
hi ErrorMsg ctermfg=black ctermbg=red cterm=bold
hi MoreMsg ctermfg=black ctermbg=red cterm=bold   

" Enable plugins and load plugin for the detected file type.
filetype plugin on
	
" Tmux color configuration
let &t_8f = "\<Esc>[38:2:%lu:%lu:%lum"
let &t_8b = "\<Esc>[48:2:%lu:%lu:%lum"
set t_Co=256
set termguicolors  " Disable true colors in tmux

" Set colorscheme
colorscheme torte

" netrw
let g:netrw_keepdir = 1

set swapfile
autocmd SwapExists * let v:swapchoice = 'e'

set listchars=tab:>-,trail:~,nbsp:+

" turn off bell
set belloff=all

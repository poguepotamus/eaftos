" Showing the line numbers
set number

" This sets tab length to 2 and uses spaces
set tabstop=2 softtabstop=0 expandtab shiftwidth=2 smarttab

" Wraps lines
set wrap linebreak nolist
set clipboard=unnamedplus

" Turns on syntax highlighting
syntax on

" Making sure vim indents
filetype indent on

" Spell checking
" `zg` to add word to file
" set spell
set spelllang=en
set spellfile="$HOME/.eaftos/config/vim/dictionary"


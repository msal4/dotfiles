" Load settings
lua require('set')
lua require('let')

" Load plugins (must be after 'set' and 'let')
lua require('plugins')

"Load remaining config
lua require('mappings')
lua require('lsp')
lua require('treesitter')
lua require('format')

colorscheme mymax

" <--------------------->
" @      Mappings       @
" <--------------------->

" Esc
imap fd <ESC>

" Movement
nmap j gj
nmap k gk

" Window
nnoremap <leader>w <C-w>

" Vimrc
nnoremap <leader>ev :vsp $MYVIMRC <CR>
nnoremap <leader>sv :source $MYVIMRC <CR>

" Buffer
nnoremap <leader>bn :bn <CR>
nnoremap <leader>bp :bp <CR>
nnoremap <leader>bd :bd <CR>
nnoremap <leader>ba :ba <CR>
nnoremap <leader>ls :ls <CR>
nnoremap <leader>bad :%bd\|e#\|bd# <CR>

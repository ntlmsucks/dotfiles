syntax on
set number
set relativenumber
"colo default
set autoindent
set tabstop=4


" plugin manager
call plug#begin('~/.vim/plugged')
Plug 'neoclide/coc.nvim', {'branch': 'release'}
call plug#end()

" coc diagnostics
highlight CocErrorHighlight cterm=underline ctermfg=red gui=underline guifg=#ff0000
highlight CocWarningHighlight cterm=underline ctermfg=yellow gui=underline guifg=#ffff00

" lsp navigation
nmap gd <Plug>(coc-definition)
nmap gr <Plug>(coc-references)
nmap [c <Plug>(coc-diagnostic-prev)
nmap ]c <Plug>(coc-diagnostic-next)

highlight Pmenu ctermbg=black ctermfg=white
highlight PmenuSel ctermbg=blue ctermfg=white

" hover documentation
nnoremap K :call CocActionAsync('doHover')<CR>

" rename variable
nmap <leader>rn <Plug>(coc-rename)

" coc completion
set hidden
set updatetime=300
set signcolumn=yes
highlight SignColumn ctermbg=black guibg=#000000


inoremap <silent><expr> <C-f>
      \ coc#pum#visible() ? coc#pum#confirm() : "\<C-f>"

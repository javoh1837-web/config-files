" --- Plugins ---
call plug#begin()

Plug 'tpope/vim-surround'                    " Surround selections (ysw, cs, ds)
Plug 'tpope/vim-commentary'                  " Commenting with gcc & gc
Plug 'preservim/nerdtree'                    " File explorer
Plug 'vim-airline/vim-airline'              " Status bar
Plug 'vim-airline/vim-airline-themes'       " Airline themes
Plug 'ryanoasis/vim-devicons'               " Developer icons (load near end for plugins)
Plug 'preservim/tagbar', {'on': 'TagbarToggle'}
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'navarasu/onedark.nvim'
Plug 'morhetz/gruvbox'
Plug 'mbbill/undotree'
Plug 'neoclide/coc.nvim', {'branch': 'release'}
Plug 'lepture/vim-jinja'
Plug 'tpope/vim-fugitive'                    " Git integration
Plug 'matze/vim-move'                        " Move lines/blocks
Plug 'voldikss/vim-floaterm'                 " Floating terminal
Plug 'vim-python/python-syntax'
Plug 'alvan/vim-closetag'

call plug#end()

" --- General Configuration ---
set number
set relativenumber
set mouse=a
set autoindent
set tabstop=4
set softtabstop=4
set shiftwidth=4
set smarttab
set encoding=UTF-8
set visualbell
set scrolloff=5
set nowrap
set termguicolors                            " Required for 24-bit true colors (onedark.nvim)

" --- Colorscheme & Theme ---
colorscheme gruvbox
let g:airline_theme = 'onedark'

" --- Python Syntax Options ---
let g:python_highlight_all = 1

" --- NERDTree Configuration ---
let g:NERDTreeDirArrowExpandable = "+"
let g:NERDTreeDirArrowCollapsible = "~"

nnoremap <C-f> :NERDTreeFocus<CR>
nnoremap <C-n> :NERDTreeToggle<CR>
nnoremap <C-l> :UndotreeToggle<CR>

" --- Vim Airline Configuration ---
let g:airline_powerline_fonts = 1

if !exists('g:airline_symbols')
    let g:airline_symbols = {}
endif

let g:bullets_enabled_file_types = ['markdown', 'text']

let g:airline_left_sep = ''
let g:airline_left_alt_sep = ''
let g:airline_right_sep = ''
let g:airline_right_alt_sep = ''
let g:airline_symbols.branch = ''
let g:airline_symbols.readonly = ''
let g:airline_symbols.linenr = ''

" --- Tagbar ---
nmap <F6> :TagbarToggle<CR>

" --- Search Mappings ---
nnoremap <F3> :noh<CR>

" --- Floaterm Configuration ---
let g:floaterm_keymap_new    = '<F7>'
let g:floaterm_keymap_prev   = '<F8>'
let g:floaterm_keymap_next   = '<F9>'
let g:floaterm_keymap_toggle = '<F12>'

" Run current Python script in Floaterm
nnoremap <F5> :w<CR>:FloatermNew --autoclose=0 python3 %<CR>

" --- CoC Configuration ---
let g:coc_disable_startup_warning = 1

" Confirm selection on <CR>, trigger completion on <Tab> / <S-Tab>
inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm() : "\<CR>"
inoremap <silent><expr> <TAB> coc#pum#visible() ? coc#pum#next(1) : "\<Tab>"
inoremap <silent><expr> <S-TAB> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"

" --- Disable Middle Mouse Clicks ---
map <MiddleMouse> <Nop>
imap <MiddleMouse> <Nop>
map <2-MiddleMouse> <Nop>
imap <2-MiddleMouse> <Nop>
map <3-MiddleMouse> <Nop>
imap <3-MiddleMouse> <Nop>
map <4-MiddleMouse> <Nop>
imap <4-MiddleMouse> <Nop>

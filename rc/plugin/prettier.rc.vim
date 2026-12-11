" https://prettier.io/docs/en/options.html

let g:prettier#config#trailing_comma = 'es5'
let g:prettier#config#arrow_parens = 'always'

let g:prettier#autoformat = 0
let g:prettier#quickfix_enabled = 0

if empty(get(g:, 'prettier#exec_cmd_path', 0))
  if has('win32')
    let g:prettier#exec_cmd_path = exepath('prettier.cmd')
  elseif has('win32unix')
    let g:prettier#exec_cmd_path = exepath('prettier')
  endif
endif

command! AutoFormatEnabled :call s:autofomrat_enabled()
command! AutoFormatDisabled :call s:autofomrat_disabled()


let s:auto_format = 1

function! s:autofomrat_enabled()
  let s:auto_format = 1
endfunction
function! s:autofomrat_disabled()
  let s:auto_format = 0
endfunction
function! s:format()
  if !s:auto_format
    return
  endif

  " cmd.exe needs double quotes when vim-prettier checks the CLI version.
  let l:restore_shellslash = has('win32') && &shellslash
  if l:restore_shellslash
    set noshellslash
  endif
  try
    call prettier#Prettier(1, 1, line('$'), 0, {}, {'write': 1})
  finally
    if l:restore_shellslash
      set shellslash
    endif
  endtry
  execute "normal m'"
endfunction
augroup JsPrettier
 au!
 autocmd BufWritePost *.js,*.jsx,*.ts,*.tsx,*.less,*.css,*.vue call s:format()
augroup END

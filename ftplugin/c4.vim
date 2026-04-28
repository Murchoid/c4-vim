setlocal tabstop=2
setlocal shiftwidth=1
setlocal expandtab
setlocal autoindent
setlocal smartindent
inoremap <silent> : :<C-o>:call <SID>MaybeReindent()<CR>

function! s:MaybeReindent()
  let line = getline('.')
  let col = col('.')

  " If colon is first non-whitespace character
  if line =~ '^\s*:$'
    normal! ==
  endif
endfunction
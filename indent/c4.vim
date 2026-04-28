setlocal indentexpr=GetC4Indent()
setlocal indentkeys=o,O,0:

function! GetC4Indent()
  let lnum = prevnonblank(v:lnum - 1)

  " Closing colon line
  if getline(v:lnum) =~ '^\s*:\s*$'
    if lnum == 0
      return 0
    endif
    return max([indent(lnum) - &shiftwidth, 0])
  endif

  if lnum == 0
    return 0
  endif

  let prev = getline(lnum)
  let base = indent(lnum)

  " Opening colon (but not a closing one)
  if prev =~ ':\s*$' && prev !~ '^\s*:\s*$'
    return base + &shiftwidth
  endif

  return base
endfunction
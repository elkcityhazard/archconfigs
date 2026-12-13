" sourceModules globs for .vim files in a subdirectory relative to basePath
function! s:sourceModules(basePath, subDir)
  let l:baseDir = fnamemodify(a:basePath, ':p:h')
  let l:fullPath = l:baseDir . '/' . a:subDir
  for f in globpath(l:fullPath, '*.vim', 1, 1)
    execute 'source' fnameescape(f)
  endfor
endfunction

call s:sourceModules(expand('<sfile>'), 'modules')

" OR
" runtime! modules/*.vim

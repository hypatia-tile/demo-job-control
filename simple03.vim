function! OnExit(jobid, code, event)
  echomsg 'exit code: ' . a:code
endfunction

call jobstart(
      \ ['sh', '-c', 'exit 42'],
      \ {'on_exit': 'OnExit'}
      \ )

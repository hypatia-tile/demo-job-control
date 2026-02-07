function! OnStdout(jobid, data, event)
  echomsg string(a:data)
endfunction

let job = jobstart(
      \ ['cat'],
      \ {'on_stdout': 'OnStdout', 'stdin': 'pipe'}
      \ )

call chansend(job, "hello\n")
call chanclose(job, 'stdin')

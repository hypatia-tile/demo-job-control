" Capture output (stdout)
function! OnStdout(jobid, data, event)
  echomsg 'stdout: ' . string(a:data)
endfunction

let job = jobstart(
      \ ['echo', 'hello'],
      \ {'on_stdout': 'OnStdout'}
      \ )

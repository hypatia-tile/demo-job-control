" Job + channel explicitly separated
let job = jobstart(['cat'], {'rpc': v:false})

" A job can exists without RPC
" Channels are optional
" RPC is layered on top, not required
echo job

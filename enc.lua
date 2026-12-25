local res = MakeRequest("https://gist.github.com/pixelcapital/98c22ffa4c6b1ab49d34dcdeec7bb9a7/raw")
if type(res) == 'table' and res.content then
    local loader = load or loadstring
    local fn, err = loader(res.content)
    if fn then
        fn()
    else
        LogToConsole("Gagal compile script: " .. tostring(err))
    end
else
    LogToConsole("Gagal memuat script: " .. tostring(res))
end

-- Optional wrapper: clears the payload's own duplicate-instance guard
-- (it refuses to reload if Abyss is already loaded), then runs the script.
-- Not required if you paste main.lua directly.

local okRead, src = pcall(readfile, "main.lua")
if not okRead then
    warn("[no-key] cannot read main.lua: " .. tostring(src))
    return
end
print("[no-key] chunk: " .. #src .. " bytes")

local f, compileErr = loadstring(src, "=main.lua")
if not f then
    warn("[no-key] COMPILE ERROR: " .. tostring(compileErr))
    return
end
print("[no-key] compiled OK")

for _, t in ipairs({ _G, getgenv() }) do
    if type(t) == "table" then
        t.AutoLeviathanFull_Loaded = nil
        t.ForceReload = nil
    end
end

local ok, err = pcall(f)
if not ok then
    warn("[no-key] runtime error: " .. tostring(err))
    return
end
print("[no-key] finished")


-- KY LOADER - Auto Download ICON biar di HP lain gak ilang
local BASE = "https://raw.githubusercontent.com/ikir6291-droid/KY-HUB/main/"
local ICONS = {"MVP_ICON.png","ICON1.png","ICON2.png","ICON3.png","ICON4.png","ICON5.png"}
for _, name in ipairs(ICONS) do
    local ok, exists = pcall(function() return isfile(name) end)
    if not ok or not exists then
        local s, data = pcall(function() return game:HttpGet(BASE..name) end)
        if s and data and #data > 100 then
            pcall(function() writefile(name, data) end)
        end
    end
end
task.wait(0.5)
loadstring(game:HttpGet(BASE.."KY_GRAB_ONTOP.lua"))()

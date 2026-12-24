-- Dispatches to the matching game script stored in this repository.

local scripts = {

    [127888232241302] = { name = "Anime Pixel Legends", file = "Anime%20pixel%20lg" },
    
    [16732694052] = { name = "Fisch", file = "Fisch" },
    
    [91537598812222] = { name = "Grow a Tree and Grow an Egg", file = "Growatree" },
    
    [8304191830] = { name = "Anime Adventures", file = "Script" },
    
    [2753915549] = { name = "Blox Fruits", file = "Scriptfruit" },
    
    [107778070777162] = { name = "Steal An Egg", file = "Steal%20an%20egg" },
    
}



local selected = scripts[game.PlaceId]

if not selected then

    warn("No script configured for PlaceId: " .. tostring(game.PlaceId))
    
    return
    
end



local url = "https://raw.githubusercontent.com/DKHUBz/script/main/" .. selected.file

local ok, err = pcall(function()

    local source = game:HttpGet(url)
    
    local chunk, loadError = loadstring(source)
    
    if not chunk then
    
        error(loadError)
        
    end
    
    chunk()
    
end)



if not ok then

    warn("Failed to load " .. selected.name .. ": " .. tostring(err))
    
end

















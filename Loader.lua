local API="https://lord-license-bot-production.up.railway.app"

local RAW="https://raw.githubusercontent.com/DKHUBz/script/main/"

local games={
    
 [127888232241302]={name="Anime Pixel Legends",file="Anime%20pixel%20lg"},
    
 [16732694052]={name="Fisch",file="Fisch"},
    
 [91537598812222]={name="Chop a Tree and Grow an Egg",file="Growatree"},
    
 [8304191830]={name="Anime Adventures",file="Script"},
    
 [2753915549]={name="Blox Fruits",file="Scriptfruit"},
    
 [107778070777162]={name="Steal An Egg",file="Steal%20an%20egg"},
    
}

local gameScript=games[game.PlaceId]

if not gameScript then warn("Unsupported PlaceId: "..tostring(game.PlaceId)); return end

local req=request or http_request or (syn and syn.request) or (http and http.request)

if not req then error("[license] Executor needs request/http_request",0) end

local Http=game:GetService("HttpService")

local ok,hwid=pcall(function() if type(gethwid)=="function" then return gethwid() end; return game:GetService("RbxAnalyticsService"):GetClientId() end)

if not ok or type(hwid)~="string" or #hwid<8 then error("[license] Cannot read HWID",0) end

local key=(type(getgenv)=="function" and getgenv().LORD_LICENSE_KEY) or ""

if key=="" then
    
 local p=game:GetService("Players").LocalPlayer
    
 local gui=Instance.new("ScreenGui"); gui.Name="LordLicensePrompt"; gui.ResetOnSpawn=false; gui.IgnoreGuiInset=true
    
 local parent; pcall(function() parent=gethui() end); gui.Parent=parent or p:WaitForChild("PlayerGui")
    
 local f=Instance.new("Frame"); f.Size=UDim2.fromOffset(360,145); f.Position=UDim2.new(.5,-180,.5,-72); f.Parent=gui
    
 local t=Instance.new("TextLabel"); t.Size=UDim2.new(1,-16,0,42); t.Position=UDim2.fromOffset(8,4); t.Text="ใส่คีย์เช่า หรือเว้นว่างเพื่ออทดลองใช้ฟรี (ผู้ใช้/HWID แรก)"; t.TextWrapped=true; t.Parent=f
    
 local b=Instance.new("TextBox"); b.Size=UDim2.new(1,-16,0,38); b.Position=UDim2.fromOffset(8,50); b.PlaceholderText="LL-... หรือเว้นว่างเพื่อทดลองใช้ฟรี"; b.ClearTextOnFocus=false; b.Parent=f
    
 local go=Instance.new("TextButton"); go.Size=UDim2.new(1,-16,0,38); go.Position=UDim2.fromOffset(8,98); go.Text="ตรวจสิทธิ์"; go.Parent=f
    
 local done=false; go.Activated:Connect(function() key=b.Text; done=true end)
    
 b.FocusLost:Connect(function(enter) if enter then key=b.Text; done=true end end)
    
 repeat task.wait() until done; gui:Destroy()
    
end

key=tostring(key):gsub("^%s*(.-)%s*$","%1")

local path=key=="" and "/trial" or "/verify"

local payload=key=="" and {hwid=hwid} or {key=key,hwid=hwid}

local response=req({Url=API..path,Method="POST",Headers={ ["Content-Type"]="application/json" },Body=Http:JSONEncode(payload)})

if not response or response.StatusCode~=200 then error("[license] "..tostring(response and response.Body or "Connection failed"),0) end

local decoded,result=pcall(function() return Http:JSONDecode(response.Body) end)

if not decoded or not result or result.ok~=true then error("[license] Verification failed",0) end

local success,err=pcall(function()
        
 local source=game:HttpGet(RAW..gameScript.file)
        
 local chunk,problem=loadstring(source); if not chunk then error(problem) end; chunk()
        
    end)

if not success then warn("Failed to load "..gameScript.name..": "..tostring(err)) end























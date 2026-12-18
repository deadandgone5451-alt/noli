-- NOLI Loader - Downloads and executes NOLI from GitHub
-- Cracked by FEMY :3

local ScriptURL = "https://raw.githubusercontent.com/deadandgone5451-alt/noli/main/NOLI_Complete_Script.lua"
local ScriptPath = "FEVerse/Scripts/NOLI.luau"

if not isfolder("FEVerse") then makefolder("FEVerse") end
if not isfolder("FEVerse/Scripts") then makefolder("FEVerse/Scripts") end

print("Downloading NOLI script...")
local Ok, Data = pcall(game.HttpGet, game, ScriptURL)
if not Ok or type(Data) ~= "string" or #Data < 1000 then
	error("[NOLI Loader] Download failed: " .. tostring(Ok and ("invalid data (" .. tostring(#Data) .. " bytes)") or Data))
end

writefile(ScriptPath, Data)
print(string.format("Downloaded %d bytes -> %s", #Data, ScriptPath))

local Func, Err = loadstring(readfile(ScriptPath))
if not Func then
	error("Failed to compile script: " .. tostring(Err))
end

print("Running NOLI from disk...")
Func()

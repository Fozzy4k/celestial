--[[








Lazy test, just to report the bug mostly.

-- // Without the confusing variables and comments, this is the remote

local Event = game:GetService("ReplicatedStorage").REvents.Pokemon.Jhjxo
Event:InvokeServer(
    "Mewtwo",
    game:GetService("Players").LocalPlayer.PokemonParty,
    100,
    false,
    false,
    nil,
    false,
    "???????????????????????H??????????????????????????????????H???????????",
    "065011206508006509906501160500480780105010001110107010501100103"
)







--]]

--// Values // Doesn't need to be good I don't care

local vals = {
    pokemon = nil,
    level = nil,
    skin = nil,
    unsure1 = false,
    unsure2 = false,
    unsure3 = false
}

--// Services 
local RunService: RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local IsStudio = RunService:IsStudio()
local Event = game:GetService("ReplicatedStorage").REvents.Pokemon.Jhjxo

--// Fetch library
local ImGui
if IsStudio then
	ImGui = require(ReplicatedStorage.ImGui)
else
	local SourceURL = 'https://github.com/depthso/Roblox-ImGUI/raw/main/ImGui.lua'
	ImGui = loadstring(game:HttpGet(SourceURL))()
end

--// Spawn Function

local function spawn_pokemon()
    Event:InvokeServer(
    vals.pokemon, -- str, pokemon
    game:GetService("Players").LocalPlayer.PokemonParty, -- instance, location, could be changed to boxes i assume
    vals.level, -- int, level
    vals.unsure1, -- needs more testing, was false by default, nebula wtf is this ? // thought it was gender at first but since this is from roulette I assume its completely random.
    vals.unsure2, -- needs more testing, was false by default, nebula wtf is this ?
    vals.skin, -- str, skin
    vals.unsure3, -- when set to true it gave me an aura sometimes, honestly not a clue what this is.
    "???????????????????????H??????????????????????????????????H???????????", -- ?? validation maybe
    "065011206508006509906501160500480780105010001110107010501100103" -- ?? maybe defines IVs/EVs. I dont know.
)
end


--// Window 
local Window = ImGui:CreateWindow({
	Title = "lazy celestial test",
	Size = UDim2.new(0, 350, 0, 370),
	Position = UDim2.new(0.5, 0, 0, 70)
})
Window:Center()

local ptab = Window:CreateTab({
	Name = "pokemon",
})

Window:ShowTab(ptab) 

ptab:Button({
    Text = "Spawn Pokemon",
    Size = UDim2.fromScale(1, 0),

    Callback = function()
        spawn_pokemon(vals.pokemon, vals.level, vals.skin, vals.unsure1, vals.unsure2, vals.unsure3)
    end
})


ptab:InputTextMultiline({
	PlaceHolder = "Insert Pokemon",

    Callback = function(self, Value)
        vals.pokemon = tostring(Value)
    end
})

ptab:InputTextMultiline({
	PlaceHolder = "Insert Skin",

    Callback = function(self, Value)
        vals.skin = tostring(Value)
    end
})

ptab:ProgressSlider({
	Label = "Level",
	Value = 5,
	MinValue = 1,
	MaxValue = 100,
	ReadOnly = false,

	Callback = function(self, Value)
		vals.level = math.floor(Value)
	end,
}):SetValue(5)

local u1 = ptab:Checkbox({
	Label = "Unsure #1",
	Value = false,

    Callback = function(self, Value)
        vals.unsure1 = Value
    end
})

local u2 = ptab:Checkbox({
	Label = "Unsure #2",
	Value = false,

    Callback = function(self, Value)
        vals.unsure2 = Value
    end
})

local u3 = ptab:Checkbox({
	Label = "Unsure #3",
	Value = false,

    Callback = function(self, Value)
        vals.unsure3 = Value
    end
})

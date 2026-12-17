-- DELTA FRUIT HUNTER V1.0
-- Blox Fruits | First Sea
-- Android | Delta Executor

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local Player = Players.LocalPlayer

local Settings = {
    FruitESP = true,
    ShowDistance = true,
    AutoHunter = false,
    MythicalOnly = true
}

local function isFruit(obj)
    if not obj:IsA("Tool") then
        return false
    end

    local name = obj.Name:lower()
    return name:find("fruit") ~= nil
end

local function scanFruits()
    local found = {}

    for _, obj in ipairs(Workspace:GetDescendants()) do
        if isFruit(obj) then
            table.insert(found, obj)
        end
    end

    return found
end

print("DELTA FRUIT HUNTER LOADED")
print("First Sea Edition")

while task.wait(5) do
    local fruits = scanFruits()

    print("Found fruits:", #fruits)

    for _, fruit in ipairs(fruits) do
        print("Fruit:", fruit.Name)
    end
end

local SIZE = 9
local SEED_SLOT = 1
local FUEL_SLOT = 16
local KEEP = 16

local function fwd()
    while not turtle.forward() do
        if turtle.getFuelLevel() == 0 then
            error("Nu mai exista combustibil!")
        end
        sleep(0.5)
    end
end

local function refuel()
    local fuel = turtle.getFuelLevel()
    if fuel ~= "unlimited" and fuel < 200 then
        turtle.select(FUEL_SLOT)
        if not turtle.refuel(5) then
            error("Nu exista combustibil in slotul 16!")
        end
    end
end

local function work()
    local ok, d = turtle.inspectDown()
    if ok and d.name == "minecraft:potatoes"
    and d.state and d.state.age == 7 then
        turtle.select(SEED_SLOT)
        turtle.digDown()
        if turtle.getItemCount(SEED_SLOT) > 0 then
            turtle.placeDown()
        end
    end
end

-- ocoleste gardul: din (5,4) ajunge in (5,6)
local function detour()
    turtle.turnRight()
    fwd()
    turtle.turnLeft()
    fwd()
    fwd()
    turtle.turnLeft()
    fwd()
    turtle.turnRight()
end

local function sweep()
    for row = 1, SIZE do
        local col = 1
        while col <= SIZE do
            if not (row == 5 and col == 5) then
                work()
            end

            if col < SIZE then
                if row == 5 and col == 4 then
                    detour()
                    col = col + 2
                else
                    fwd()
                    col = col + 1
                end
            else
                col = col + 1
            end
        end

        if row < SIZE then
            if row % 2 == 1 then
                turtle.turnRight(); fwd(); turtle.turnRight()
            else
                turtle.turnLeft(); fwd(); turtle.turnLeft()
            end
        end
    end

    -- intoarcere la start pe margini
    turtle.turnRight(); turtle.turnRight()
    for i = 1, SIZE - 1 do fwd() end
    turtle.turnRight()
    for i = 1, SIZE - 1 do fwd() end
    turtle.turnRight()
end

local function dump()
    turtle.turnLeft(); turtle.turnLeft()
    for s = 2, FUEL_SLOT - 1 do
        turtle.select(s)
        turtle.drop()
    end
    local extra = turtle.getItemCount(SEED_SLOT) - KEEP
    if extra > 0 then
        turtle.select(SEED_SLOT)
        turtle.drop(extra)
    end
    turtle.turnLeft(); turtle.turnLeft()
end

while true do
    refuel()
    sweep()
    dump()
    turtle.select(SEED_SLOT)
    sleep(300)
end
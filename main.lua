local dkjson = require("modules.dkjson")

-- load settings from json
local function load_settings(path)
    local f = assert(io.open(path, "r"))
    local raw = f:read("*a")
    f:close()
    local settings, pos, err = dkjson.decode(raw, 1, nil)
    if err then
        error("Error parsing JSON: " .. err)
    end
    return settings
end

local settings = load_settings("settings.json")

local main_text = [[

<==================>
| GUESS THE NUMBER |
<==================>

(1) - START
(2) - OPTIONS
(3) - QUIT

]]      -- stores a menu in memory for the main menu

local settings_text = [[

<==================>
|     SETTINGS     |
<==================>

(1) - MINIMUM RANGE
(2) - MAXIMUM RANGE
(3) - ATTEMPTS
(4) - RETURN

]]      -- stores a menu in memory for the settings

math.randomseed(os.time())
math.random();math.random();math.random()

-- main menu
function main()
    while true do
        print(main_text)
        local choice = tonumber(io.read())
        
        if choice == 1 then
            game()
        elseif choice == 2 then
            game_settings()
        elseif choice == 3 then
            os.exit(0)
        else
            print("Invalid choice!")
        end
    end
end

-- game loop
function game()
    local secret = math.random(settings.range.min, settings.range.max)

    local attempts = settings.attempts
    local guess
    print("Guess the secret number! (" .. settings.range.min .. "-" .. settings.range.max .. ")")
    
    while attempts > 0 do
        io.write("Your guess: ")
        guess = tonumber(io.read())
        if not guess then
            print("Enter a valid number.")
        elseif guess < secret then
            print("Too low!")
            attempts = attempts - 1
        elseif guess > secret then
            print("Too high!")
            attempts = attempts - 1
        else
            print("Correct! You win!")
            return
        end
        print("Attempts left:", attempts)
    end
    
    print("Game over! The secret was:", secret)
end

-- settings menu
function game_settings()

    while true do
        print(settings_text)
        local choice = tonumber(io.read())
        if choice == 1 then
            io.write("Enter minimum range: ")
            settings.range.min = tonumber(io.read()) or settings.range.min
        elseif choice == 2 then
            io.write("Enter maximum range: ")
            settings.range.max = tonumber(io.read()) or settings.range.max
        elseif choice == 3 then
            io.write("Enter attempts: ")
            settings.attempts = tonumber(io.read()) or settings.attempts
        elseif choice == 4 then
            return
        else
            print("Invalid choice!")
        end
    end
end

-- root loop
main()
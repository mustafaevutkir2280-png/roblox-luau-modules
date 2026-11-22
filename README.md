# roblox-luau-modules

Open-source, plug-and-play Luau modules for Roblox game developers.

## Modules

| Module | Description |
|--------|-------------|
| Inventory | Grid-based inventory with stacks and weight |
| DataStore | DataStoreService wrapper with auto-retry and versioning |
| Shop | In-game shop with MarketplaceService integration |
| NPC | NPC dialogue, waypoints, aggro system |
| Physics | Cart and vehicle physics helpers |

## Quick Start

```lua
local Inventory = require(game.ReplicatedStorage.Modules.Inventory)
local inv = Inventory.new(player, { maxSlots = 20, maxWeight = 100 })
inv:addItem("Sword", 1)
print(inv:getItems())
```

## Timer

A Heartbeat-based countdown timer with full lifecycle control.

```lua
local Timer = require(game.ServerScriptService.Modules.Timer)

-- one-shot timer
local t = Timer.new(5, function() print("Done!") end)

-- looping timer
local loop = Timer.new(1, function() print("tick") end, { loop = true })
loop:stop()
loop:resume()
loop:destroy()
```

**API:** `new(duration, callback, config)`, `start`, `stop`, `pause`, `resume`, `reset`, `restart`, `getElapsed`, `getRemaining`, `isRunning`, `isCompleted`, `destroy`

## Contributing

Pull requests welcome. Add your module under src/ and open a PR.

## License

MIT (c) 2026 mustafaevutkir2280-png

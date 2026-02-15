Config = {}

Config.Collectibles = {
    ["forest_relic_01"] = {
        label = "Starożytna Relikwia",
        coords = vector3(-1532.45, 425.12, 110.5),
        model = `p_antique_watch01x`,
        item = "gold_nugget",
        count = 1,
        anim = { dict = "script_rc@c3@gold_miner@pickup", clip = "pickup_gold" }
    },
    ["blackwater_coin_01"] = {
        label = "Stara Moneta",
        coords = vector3(-812.3, -1235.1, 43.0),
        model = `p_coin01x`,
        item = "old_coin",
        count = 5,
        anim = { dict = "script_rc@c3@gold_miner@pickup", clip = "pickup_gold" }
    }
}
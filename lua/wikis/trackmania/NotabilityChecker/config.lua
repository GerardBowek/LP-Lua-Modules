---
-- @Liquipedia
-- page=Module:NotabilityChecker/config
--
-- Please see https://github.com/Liquipedia/Lua-Modules to contribute
--

local TIER_1_POINTS = {
	{maxPlacement = 1, points = 250},
	{maxPlacement = 8, points = 150},
	{maxPlacement = 16, points = 100},
	{points = 10},
}

local TIER_2_POINTS = {
	{maxPlacement = 1, points = 150},
	{maxPlacement = 8, points = 75},
	{maxPlacement = 16, points = 20},
	{points = 5},
}

local TIER_3_POINTS = {
	{maxPlacement = 1, points = 100},
	{maxPlacement = 4, points = 50},
	{maxPlacement = 8, points = 20},
	{maxPlacement = 16, points = 10},
	{points = 5},
}

local TIER_4_POINTS = {
	{maxPlacement = 1, points = 40},
	{maxPlacement = 4, points = 20},
	{maxPlacement = 8, points = 10},
	{maxPlacement = 16, points = 5},
	{points = 2},
}

local TIER_5_POINTS = {
	{maxPlacement = 1, points = 20},
	{maxPlacement = 4, points = 10},
	{maxPlacement = 8, points = 5},
	{maxPlacement = 16, points = 2},
	{points = 0},
}

---@type NotabilityCheckerConfig
return {
	thresholds = {notable = 250},
	maxCoaches = 1,
	tiers = {
		[1] = {
			ignoreDateLoss = true,
			points = {
				general = TIER_1_POINTS,
				campaign = TIER_1_POINTS * 0.5,
			},
		},
		[2] = {
			ignoreDateLoss = true,
			points = {
				general = TIER_2_POINTS,
				campaign = TIER_2_POINTS * 0.5,
			},
		},
		[3] = {
			ignoreDateLoss = true,
			points = {
				general = TIER_3_POINTS,
				campaign = TIER_3_POINTS * 0.5,
			},
		},
		[4] = {
			ignoreDateLoss = true,
			points = {
				general = TIER_4_POINTS,
				campaign = TIER_4_POINTS * 0.5,
			},
		},
		[5] = {
			ignoreDateLoss = true,
			points = {
				general = TIER_5_POINTS,
				campaign = TIER_5_POINTS * 0.5,
			},
		},
	},
}

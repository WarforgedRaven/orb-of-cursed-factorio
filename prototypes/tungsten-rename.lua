local flib = require("__flib__.locale")
local function Find_set(lookup_table)
	local set = {}
	for _, value in pairs(lookup_table) do
		if string.find(value.name, "tungsten") then
			table.insert(set, value)
		end
	end
	return set
end

local tungsten_prototypes = Find_set(table.deepcopy(data.raw["item"]))
local tungsten_recipes = Find_set(table.deepcopy(data.raw["recipe"]))

for _, tungsten_prototype in ipairs(tungsten_prototypes) do
	tungsten_prototype.localised_name = { "", "PURPLE? ", flib.of(tungsten_prototype) }
    data.extend({tungsten_prototype})
end

for _, tungsten_recipe in ipairs(tungsten_recipes) do
	tungsten_recipe.localised_name = { "", "PURPLE? ", flib.of(tungsten_recipe) }
    data.extend({tungsten_recipe})
end

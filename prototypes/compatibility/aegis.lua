if mods["bellicos-and-aegis"] then
	data:extend({
		{
			type = "recipe-category",
			name = "canister-barreling",
		},
	})

	local machine = data.raw["assembling-machine"]["electric-barreling-machine"]
	table.insert(machine.crafting_categories, "canister-barreling")

	for _, recipe in pairs(data.raw.recipe) do
		if recipe.categories and (recipe.subgroup == "canister-filling" or recipe.subgroup == "canister-emptying") then
			table.insert(recipe.categories, "canister-barreling")
		end
	end

	data.raw["item-subgroup"]["canister-filling"].group = "barreling"
	data.raw["item-subgroup"]["canister-filling"].order = "e-a"
	data.raw["item-subgroup"]["canister-emptying"].group = "barreling"
	data.raw["item-subgroup"]["canister-emptying"].order = "e-b"
end

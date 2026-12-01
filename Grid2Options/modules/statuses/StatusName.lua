local L = Grid2Options.L

Grid2Options:RegisterStatusOptions("name", "misc", function(self, status, options, optionParams)
	options.displayPetOwner = {
		type = "toggle",
		order = 30,
		width = "full",
		name = L["Display Pet's Owner"],
		desc = L["Display the pet's owner name instead of the pet name."],
		get = function()
			return status.dbx.displayPetOwner
		end,
		set = function(_, v)
			status.dbx.displayPetOwner = v or nil
			status:UpdateDB()
			status:UpdateAllIndicators()
		end,
	}
	options.displayVehicleOwner = {
		type = "toggle",
		order = 40,
		width = "full",
		name = L["Display Vehicle's Owner"],
		desc = L["Display the vehicle's owner name instead of the vehicle name."],
		get = function()
			return status.dbx.displayVehicleOwner
		end,
		set = function(_, v)
			status.dbx.displayVehicleOwner = v or nil
			status:UpdateDB()
			status:UpdateAllIndicators()
		end,
		disabled = function()
			return status.dbx.displayPetOwner
		end,
	}
end)

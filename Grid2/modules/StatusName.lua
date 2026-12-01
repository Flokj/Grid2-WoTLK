local Grid2 = Grid2
local Name = Grid2.statusPrototype:new("name")
Name.IsActive = Grid2.statusLibrary.IsActive

local UnitName = UnitName
local UnitHasVehicleUI = UnitHasVehicleUI

local displayPetOwner
local displayVehicleOwner
local GetTextNoPet

local function GetText1(self, unit)
	return UnitName(unit)
end

local function GetText3(self, unit)
	local owner = Grid2:GetOwnerUnitByUnit(unit)
	if owner and (displayPetOwner or (displayVehicleOwner and UnitHasVehicleUI(owner))) then
		unit = owner
	end
	return GetTextNoPet(self, unit)
end

function Name:UNIT_NAME_UPDATE(_, unit)
	self:UpdateIndicators(unit)
end

function Name:OnEnable()
	self:RegisterEvent("UNIT_NAME_UPDATE")
end

function Name:OnDisable()
	self:UnregisterEvent("UNIT_NAME_UPDATE")
end

function Name:GetTooltip(unit, tip)
	tip:SetUnit(unit)
end

function Name:UpdateDB()
	local dbx = self.dbx
	GetTextNoPet = GetText1
	displayPetOwner = dbx.displayPetOwner
	displayVehicleOwner = dbx.displayVehicleOwner
	Name.GetText = (displayPetOwner or displayVehicleOwner) and GetText3 or GetTextNoPet
end

local function Create(baseKey, dbx)
	Grid2:RegisterStatus(Name, {"text", "tooltip"}, baseKey, dbx)
	Name:UpdateDB()
	return Name
end

Grid2.setupFunc["name"] = Create
Grid2:DbSetStatusDefaultValue("name", {type = "name"})

--Inhaler stuff
AddReplicableComponent("asthma")

local ActionHandler = GLOBAL.ActionHandler
local USE_INHALER = AddAction("NINTEN_INHALER", "Use Inhaler", function(act)
	if act.doer then
		if act.doer.prefab == "gramninten" then
			if (act.doer.components.asthma.isAsthmaWarning or act.doer.components.asthma.isAsthamaAttack) and act.invobject then
				return act.invobject.components.ninteninhaler:UseInhaler(act.doer)
			else act.doer.components.talker:Say("I don't need my inhaler.")
			end
		else
			local line = "I don't need this!"
			if act.doer.prefab == "wx78" then line = "I HAVE NO USE FOR THIS" end
			act.doer.components.talker:Say(line)
		end
	end
end)

USE_INHALER.silent_fail = true
USE_INHALER.mount_valid = true

AddStategraphActionHandler("wilson", ActionHandler(GLOBAL.ACTIONS.NINTEN_INHALER, "dolongaction"))
AddStategraphActionHandler("wilson_client", ActionHandler(GLOBAL.ACTIONS.NINTEN_INHALER, "dolongaction"))

local function canUseInhaler(inst, doer, actions, right) 
	table.insert(actions, GLOBAL.ACTIONS.NINTEN_INHALER)
end
AddComponentAction("INVENTORY", "ninteninhaler", canUseInhaler)


local BREAK_BREAD = AddAction("NINTEN_BREAK_BREAD", "Break Bread", function(act)
    if act.doer then
        local firsthalf = GLOBAL.SpawnPrefab("magic_bread_split")
        local secondhalf = GLOBAL.SpawnPrefab("magic_bread_split")
        firsthalf.components.linkedteleporter:LinkToPrefab(secondhalf)
        secondhalf.components.linkedteleporter:LinkToPrefab(firsthalf)
        act.doer.components.inventory:GiveItem(firsthalf, nil, act.doer:GetPosition())
        act.doer.components.inventory:GiveItem(secondhalf, nil, act.doer:GetPosition())
        act.invobject:DoTaskInTime(0, function() act.invobject:Remove() end)

        return true
    end
end)
BREAK_BREAD.mount_valid = true

AddStategraphActionHandler("wilson", ActionHandler(GLOBAL.ACTIONS.NINTEN_BREAK_BREAD, "dolongaction"))
AddStategraphActionHandler("wilson_client", ActionHandler(GLOBAL.ACTIONS.NINTEN_BREAK_BREAD, "dolongaction"))

local function canBreakBread(inst, doer, actions, right)
    if inst:HasTag("unsplitbread") and doer:HasTag("nintencraft") then
        table.insert(actions, GLOBAL.ACTIONS.NINTEN_BREAK_BREAD)
    end
end
AddComponentAction("INVENTORY", "inspectable", canBreakBread)

local TELEPORT_BREAD = AddAction("NINTEN_TELEPORT_BREAD", "Teleport", function(act)
    if act.doer then
        act.invobject.components.linkedteleporter:Teleport(act.doer)
        return true
    end 
end)
TELEPORT_BREAD.mount_valid = true

AddStategraphActionHandler("wilson", ActionHandler(GLOBAL.ACTIONS.NINTEN_TELEPORT_BREAD, "doshortaction"))
AddStategraphActionHandler("wilson_client", ActionHandler(GLOBAL.ACTIONS.NINTEN_TELEPORT_BREAD, "doshortaction"))

local function canTeleportBread(inst, doer, actions, right)
    if inst.components.linkedteleporter and inst.components.linkedteleporter:CanTeleport() then
        table.insert(actions, GLOBAL.ACTIONS.NINTEN_TELEPORT_BREAD)
    end
end
AddComponentAction("INVENTORY", "linkedteleporter", canTeleportBread)
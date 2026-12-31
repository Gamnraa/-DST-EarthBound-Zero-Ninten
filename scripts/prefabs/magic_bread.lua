local assets =
{
    Asset("ANIM", "anim/ground_inhaler_ninten.zip"),
}

local function fn_full()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)

    inst:AddTag("unsplitbread")

    inst.AnimState:SetBank("ground_inhaler_ninten")
    inst.AnimState:SetBuild("ground_inhaler_ninten")
    inst.AnimState:PlayAnimation("idle")

    MakeInventoryFloatable(inst)

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    --------------------
    inst:AddComponent("inspectable")

    inst:AddComponent("inventoryitem")
	inst.inventory = inst.components.inventoryitem
	inst.inventory.imagename = "inhaler_ninten"
	inst.inventory.atlasname = "images/inventoryimages/inhaler_ninten.xml"
	MakeHauntableLaunch(inst)

    return inst
end

local function fn_split()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)

    inst.AnimState:SetBank("ground_inhaler_ninten")
    inst.AnimState:SetBuild("ground_inhaler_ninten")
    inst.AnimState:PlayAnimation("idle")

    inst:AddTag("irreplaceable")
    inst:AddTag("nonpotatable")

    MakeInventoryFloatable(inst)

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    --------------------
    inst:AddComponent("inspectable")

    inst:AddComponent("inventoryitem")
	inst.inventory = inst.components.inventoryitem
	inst.inventory.imagename = "inhaler_ninten"
	inst.inventory.atlasname = "images/inventoryimages/inhaler_ninten.xml"
	MakeHauntableLaunch(inst)

    inst:AddComponent("linkedteleporter")
    inst.components.linkedteleporter.onteleportfn = function(inst)
        inst.components.linkedteleporter.target:Remove()
        inst:Remove()
    end

    return inst
end

return Prefab("magic_bread_full", fn_full, assets),
        Prefab("magic_bread_split", fn_split, assets)
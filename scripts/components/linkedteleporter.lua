local LinkedTeleporter = Class(function(self, inst, target)
    self.inst = inst
    self.target = target
    self.onteleportfn = nil
end)

function LinkedTeleporter:LinkToPrefab(other)
    self.target = other
end

function LinkedTeleporter:CanTeleport()
    return self.target and self.target:IsValid() and self.inst:GetPosition() ~= self.target:GetPosition()
end

function LinkedTeleporter:Teleport(guy)
    local pos = self.target:GetPosition()
    guy.Transform:SetPosition(pos.x, pos.y, pos.z)
    if self.onteleportfn then
        self.onteleportfn(self.inst, self.target, guy)
    end
end

return LinkedTeleporter
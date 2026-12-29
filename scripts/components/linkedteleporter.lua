local LinkedTeleporter = Class(function(self, inst, target)
    self.target = target
    self.onteleportfn = nil
end)

function LinkedTeleporter:LinkToPrefab(other)
    self.target = other
end

function LinkedTeleporter:CanTeleport()
    return self.target and self.target:IsValid() and self.inst.Transform:GetPosition() ~= self.target.Transform:GetPosition()
end

function LinkedTeleporter:Teleport(guy)
    guy.Transform:SetPosition(self.target:GetPosition())
    if self.onteleportfn then
        self:onteleportfn(self.inst, self.target, guy)
    end
end

return LinkedTeleporter
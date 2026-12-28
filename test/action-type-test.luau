local vide = require "../src/"

local action = vide.action

action(function(self: TextBox)
    self:CaptureFocus()
end)

action(function(self: TextBox | Frame)
    print(self.Visible)
end, 2)

action(function(self: Instance)
    self.Name = "name"
end)

action(function(self)
    self.Name = "name"
    self.InvalidProperty = true -- should error
end)

action(function() end)

action("bad value") -- should error
action(function(self: TextBox) end, "bad value") -- should error

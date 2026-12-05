-- LayerSwap turns its Host on at every login, whatever you set before. With this, Host is off from
-- the first run, and stays the way you left it across logins and reloads: on only once you turn it on.
--
-- LayerSwap's own saved Host can't tell your on from its login's, so the addon keeps its own: whether
-- Host was on when you logged out or reloaded (ns.db.layerSwapHost, none yet = off).
--
-- LayerSwap's Host switch is local to its file. Its Host checkbox in the options (LayerSwapOptionHost,
-- made at login) is the way in: .get() reads Host, and its click turns Host off as the checkbox
-- does, without the chat lines /ls off prints.
local _, ns = ...

local keepOff -- Host is to be off once LayerSwap has set it at login

ns.On("PLAYER_LOGIN", function()
	keepOff = ns.db.layerSwapHost ~= true
end)

ns.On("PLAYER_ENTERING_WORLD", function()
	if not keepOff then return end
	keepOff = false -- the first one only, as LayerSwap
	C_Timer.After(0, function() -- after LayerSwap's own handler has turned it on
		local box = LayerSwapOptionHost
		if not (box and box.get and box.get()) then return end
		box:SetChecked(false)
		box:GetScript("OnClick")(box)
	end)
end)

ns.On("PLAYER_LOGOUT", function() -- a /reload too
	if type(LayerSwapDB) == "table" then ns.db.layerSwapHost = LayerSwapDB.hosting == true end
end)

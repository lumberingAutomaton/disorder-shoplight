-- Blizzard shows this overlay whenever the shop has new products. It only ever
-- shows or hides it, so making it transparent once per load is enough.
local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_LOGIN")
f:SetScript("OnEvent", function()
    local overlay = StoreMicroButton and StoreMicroButton.NotificationOverlay
    if overlay then
        overlay:SetAlpha(0)
    end
end)

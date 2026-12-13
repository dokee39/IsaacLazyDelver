local mod = RegisterMod("Lazy Delver", 1)

local state = require("lazy_delver.state")
local map = require("lazy_delver.map")
local room = require("lazy_delver.room")
local render = require("lazy_delver.render")

mod:AddCallback(ModCallbacks.MC_POST_NEW_ROOM, function()
  state.check()
  room.door_check()
  render.refresh()
end)
mod:AddCallback(ModCallbacks.MC_POST_UPDATE, function()
  render.tab_hold_check()
end)
mod:AddCallback(ModCallbacks.MC_POST_RENDER, function()
  render.render()
end)
mod:AddCallback(ModCallbacks.MC_POST_EFFECT_INIT, function(_, effect)
  room.bomb_check(effect)
  render.refresh()
end, EffectVariant.BOMB_EXPLOSION)

local function on_open_all_doors()
  if state.is_ignored() then return end
  local lid = Game():GetLevel():GetCurrentRoomDesc().ListIndex
  map.clear_fake_neighbors(lid)
  render.refresh()
end

mod:AddCallback(ModCallbacks.MC_USE_ITEM, on_open_all_doors, CollectibleType.COLLECTIBLE_DADS_KEY)
mod:AddCallback(ModCallbacks.MC_USE_CARD, on_open_all_doors, Card.CARD_GET_OUT_OF_JAIL)
mod:AddCallback(ModCallbacks.MC_USE_CARD, on_open_all_doors, Card.CARD_SOUL_CAIN)

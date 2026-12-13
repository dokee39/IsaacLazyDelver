---@module "lazy_delver.state"

local C = require("lazy_delver.const")
local log = require("lazy_delver.log")

local M = {}

---@type integer?
local seed = nil
---@type LevelStage?
local stage = nil
---@type StageType?
local stage_type = nil

local dimension = C.DIMENSION.MAIN
function M.get_dimension() return dimension end

local has_changed = true
function M.has_changed() return has_changed end
function M.done() has_changed = false end

local ignored = false
function M.is_ignored()
  return ignored or has_changed or dimension == C.DIMENSION.OTHER
end

function M.is_lost_cursed()
  return Game():GetLevel():GetCurses() & LevelCurse.CURSE_OF_THE_LOST ~= 0
end

function M.is_off_grid()
  return Game():GetLevel():GetCurrentRoomDesc().GridIndex < 0
end


local ENTRANCE_ITEMS = {
  CollectibleType.COLLECTIBLE_DOG_TOOTH,
  CollectibleType.COLLECTIBLE_YO_LISTEN,
  CollectibleType.COLLECTIBLE_SPELUNKER_HAT,
}


function M.can_see_entrance()
  local game = Game()
  if game:GetLevel():GetCanSeeEverything() then
    return true
  end
  for i = 0, game:GetNumPlayers() - 1 do
    local player = Isaac.GetPlayer(i)
    for _, item_type in ipairs(ENTRANCE_ITEMS) do
      if player:HasCollectible(item_type) then
        return true
      end
    end
  end
  return false
end

function M.can_see_red()
  local game = Game()
  for i = 0, game:GetNumPlayers() - 1 do
    local player = Isaac.GetPlayer(i)
    local active0, active1 = player:GetActiveItem(0), player:GetActiveItem(1)
    if active0 == CollectibleType.COLLECTIBLE_RED_KEY or
       active1 == CollectibleType.COLLECTIBLE_RED_KEY then
      return true
    end
    local card0, card1 = player:GetCard(0), player:GetCard(1)
    if card0 == Card.CARD_CRACKED_KEY or card1 == Card.CARD_CRACKED_KEY or
       card0 == Card.CARD_SOUL_CAIN or card1 == Card.CARD_SOUL_CAIN then
      return true
    end
  end
  return false
end

function M.is_mirror_stage()
  if stage_type ~= StageType.STAGETYPE_REPENTANCE and
     stage_type ~= StageType.STAGETYPE_REPENTANCE_B then
    return false
  end
  return stage == LevelStage.STAGE1_2 or
         (stage == LevelStage.STAGE1_1 and
          Game():GetLevel():GetCurses() & LevelCurse.CURSE_OF_LABYRINTH ~= 0)
end

---@param level Level
local function get_current_dimension(level)
  local desc = level:GetCurrentRoomDesc()
  if not desc or not desc.Data then
    return C.DIMENSION.MAIN
  end
  for dim = 1, 2 do
    local dim_desc = level:GetRoomByIdx(desc.SafeGridIndex, dim)
    if dim_desc and dim_desc.Data and
       GetPtrHash(dim_desc) == GetPtrHash(desc) then
      if dim == 1 and M.is_mirror_stage() then
        return C.DIMENSION.MIRROR
      else
        return C.DIMENSION.OTHER
      end
    end
  end
  return C.DIMENSION.MAIN
end


---@param level Level
function M.update(level)
  stage = level:GetStage()
  seed = Game():GetSeeds():GetStageSeed(stage)
  stage_type = level:GetStageType()
  dimension = get_current_dimension(level)

  log.new_level(stage, stage_type):info()

  if level:IsAscent() or
     level:GetStage() == LevelStage.STAGE8 or
     Game():IsGreedMode() then
    ignored = true
    log.info("This level was ignored.")
    return
  else
    ignored = false
  end
end

function M.check()
  if has_changed then return end

  local level = Game():GetLevel()
  local current_stage = level:GetStage()
  local current_stage_type = level:GetStageType()
  if Game():GetSeeds():GetStageSeed(current_stage) ~= seed then
    has_changed = true
  end

  if current_stage ~= stage or current_stage_type ~= stage_type then
    has_changed = true
  end

  if not has_changed then
    dimension = get_current_dimension(level)
  end
end


return M

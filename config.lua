-- path-of-exile-2-menu module set (build zh2q-e1fcf5)
local weights = {
  core = 3,,
  utils = 7,,
  misc = 3,}

local M = {}

M.BUILD = "zh2q-e1fcf5"

function M.pick_core()
  local out = {}
  for key, weight in pairs(weights) do
    if weight >= 5 then out[#out + 1] = key end
  end
  table.sort(out)
  return out
end

return M
-- 4qdn-1070

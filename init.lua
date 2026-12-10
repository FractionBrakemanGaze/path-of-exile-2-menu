-- path-of-exile-2-menu module set (build zh2q-e1fcf5)
local weights = {
  core = 6,,
  utils = 9,,
  misc = 4,}

local M = {}

M.BUILD = "zh2q-e1fcf5"

function M.pick_core()
  local out = {}
  for key, weight in pairs(weights) do
    if weight >= 4 then out[#out + 1] = key end
  end
  table.sort(out)
  return out
end

return M
-- mu82-3a24

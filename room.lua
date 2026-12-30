local room = {}

function room.draw()
  local w = love.graphics.getWidth()
  local h = love.graphics.getHeight()

  local floorY = h * 0.55

  -- Background wall
  love.graphics.setColor(0.055, 0.065, 0.11)
  love.graphics.rectangle("fill", 0, 0, w, floorY)

  -- Floor
  love.graphics.setColor(0.09, 0.11, 0.17)
  love.graphics.rectangle("fill", 0, floorY, w, h - floorY)

  -- Wall-floor boundary
  love.graphics.setColor(0.16, 0.19, 0.27)
  love.graphics.rectangle("fill", 0, floorY - 4, w, 8)

  love.graphics.setColor(1, 1, 1)
end

return room

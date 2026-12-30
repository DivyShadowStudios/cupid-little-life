local room = {}

room.images = {}
room.state = "lit"

function room.load()
  room.images.lit = love.graphics.newImage("Room/room_lit.png")
  room.images.dark = love.graphics.newImage("Room/room_dark.png")

  print("Room backgrounds loaded :3")
end

function room.setState(state)
  if room.images[state] then
    room.state = state
  end
end

function room.draw()
  local w = love.graphics.getWidth()
  local h = love.graphics.getHeight()

  local background = room.images[room.state]

  if background then
    love.graphics.setColor(1, 1, 1, 1)

    love.graphics.draw(background, 0, 0, 0, w / background:getWidth(), h / background:getHeight())
  end
end

return room

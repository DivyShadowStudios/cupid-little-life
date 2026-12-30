local nubi = {}
local room = require("room")
local ui = require("ui")

-- Animation settings
nubi.frames = {}
nubi.currentFrame = 1
nubi.frameDuration = 0.18
nubi.timer = 0

-- Display settings
nubi.scale = 4

function love.load()
  love.graphics.setDefaultFilter("nearest", "nearest")

  -- Loading stuff
  room.load()
  ui.load()

  -- Loading the idle animation frames
  local path = "Nubi/idle"
  local files = love.filesystem.getDirectoryItems(path)

  -- Sorting the filenames to ensure correct animation order
  table.sort(files)

  for _, file in ipairs(files) do
    if file:match("%.png$") then
      local image = love.graphics.newImage(path .. "/" .. file)
      table.insert(nubi.frames, image)
    end
  end

  print("Loaded Nubi's idle frames: " .. #nubi.frames)
end

 -- Mouse input
function love.mousepressed(x, y, button)
  ui.mousepressed(x, y, button)
end

function love.mousereleased(x, y, button)
  ui.mousereleased()
end

function love.update(dt)
  if #nubi.frames == 0 then
    return
  end

  -- Animation timer
  nubi.timer = nubi.timer + dt

  if nubi.timer >= nubi.frameDuration then
    nubi.timer = nubi.timer - nubi.frameDuration

    nubi.currentFrame = nubi.currentFrame + 1

    if nubi.currentFrame > #nubi.frames then
      nubi.currentFrame = 1
    end
  end
end

-- Keyboard input
function love.keypressed(key)
  if key == "l" then
    room.setState("lit")
  elseif key == "d" then
    room.setState("dark")
  end
end

-- Drawing the scene bro

function love.draw()
  love.graphics.clear(0.055, 0.065, 0.11)
  room.draw()

  if #nubi.frames == 0 then
    return
  end

  local screenWidth = love.graphics.getWidth()
  local screenHeight = love.graphics.getHeight()
  local x = screenWidth / 2
  local groundY = screenHeight * 0.80

  local frame = nubi.frames[nubi.currentFrame]

  local scaleFactor = math.min(screenWidth / 854, screenHeight / 480)

  love.graphics.setColor(1, 1, 1, 1)

  -- Drawing Nubi at the centre of the screen
  love.graphics.draw(frame, x, groundY, 0, nubi.scale * scaleFactor, nubi.scale * scaleFactor, frame:getWidth() / 2, frame:getHeight())

  ui.draw()
end


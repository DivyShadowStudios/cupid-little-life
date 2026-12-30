local ui = {}
ui.pressedButton = nil

ui.buttons = {
  {
    name = "FEED",
    normal = "ui/buttons_normal/feed_normal.png",
    pressed = "ui/buttons_pressed/feed_pressed.png"
  },

  {
    name = "PLAY",
    normal = "ui/buttons_normal/play_normal.png",
    pressed = "ui/buttons_pressed/play_pressed.png"
  },

  {
    name = "CLEAN",
    normal = "ui/buttons_normal/clean_normal.png",
    pressed = "ui/buttons_pressed/clean_pressed.png"
  },

  {
    name = "MEDS",
    normal = "ui/buttons_normal/meds_normal.png",
    pressed = "ui/buttons_pressed/meds_pressed.png"
  },

  {
    name = "LIGHT",
    normal = "ui/buttons_normal/light_normal.png",
    pressed = "ui/buttons_pressed/light_pressed.png"
  },

  {
    name = "LOVE",
    normal = "ui/buttons_normal/love_normal.png",
    pressed = "ui/buttons_pressed/love_pressed.png"
  }
}

local function getButtonLayout()
  local w = love.graphics.getWidth()
  local h = love.graphics.getHeight()

  local scaleFactor = math.min(w / 854, h / 480)

  local scale = 2 * scaleFactor
  local buttonSize = 32 * scale
  local gap = 10 * scaleFactor

  local totalWidth = (#ui.buttons * buttonSize) + (#ui.buttons - 1) * gap

  local startX = (w - totalWidth) / 2
  local y = h - buttonSize - (25 * scaleFactor)

  return startX, y, buttonSize, gap, scale
end

function ui.draw()
  local startX, y, buttonSize, gap, scale = getButtonLayout()

  for i, button in ipairs(ui.buttons) do
    local x = startX + (i - 1) * (buttonSize + gap)

    love.graphics.setColor(1, 1, 1, 1)

    local image = button.normalImage

    if ui.pressedButton == i then
      image = button.pressedImage
    end

    love.graphics.setColor(1, 1, 1, 1)

    love.graphics.draw(image, x, y, 0, scale, scale)
  end
end

function ui.mousepressed(mx, my, button)
  if button ~= 1 then
    return
  end

  local startX, y, buttonSize, gap = getButtonLayout()

  for i, button in ipairs(ui.buttons) do
    local x = startX + (i - 1) * (buttonSize + gap)

    if mx >= x and mx <= x + buttonSize and my >= y and my <= y + buttonSize then
      ui.pressedButton = i
      print("Clicked button: " .. button.name)
      return button.name
    end
  end
end

function ui.load()
  ui.pressedButton = nil
  for _, button in ipairs(ui.buttons) do
    button.normalImage = love.graphics.newImage(button.normal)
    button.pressedImage = love.graphics.newImage(button.pressed)
  end
end

function ui.mousereleased()
  ui.pressedButton = nil
end

return ui

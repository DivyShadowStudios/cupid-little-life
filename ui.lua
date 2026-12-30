local ui = {}
local buttons = {"FEED", "PLAY", "CLEAN", "MEDS", "LIGHT", "LOVE"}

function ui.draw()
  local w = love.graphics.getWidth()
  local h = love.graphics.getHeight()

  local buttonWidth = 105
  local buttonHeight = 65
  local gap = 9

  local totalWidth = (#buttons * buttonWidth) + (#buttons - 1) * gap

  local startX = (w - totalWidth) / 2
  local y = h - buttonHeight - 12

  for i, label in ipairs(buttons) do
    local x = startX + (i - 1) * (buttonWidth + gap)

    -- Button background :0
    love.graphics.setColor(0.075, 0.09, 0.15)
    love.graphics.rectangle("fill", x, y, buttonWidth, buttonHeight)

    -- Button borders
    love.graphics.setColor(0.25, 0.30, 0.42)
    love.graphics.rectangle("line", x, y, buttonWidth, buttonHeight)

    -- Button labels
    love.graphics.setColor(0.75, 0.80, 0.90)
    love.graphics.printf(label, x, y + 40, buttonWidth, "center")
  end

  love.graphics.setColor(1, 1, 1)
end

function ui.mousepressed(mx, my, button)
  if button ~= 1 then
    return
  end

  local w = love.graphics.getWidth()
  local h = love.graphics.getHeight()

  local buttonWidth = 105
  local buttonHeight = 65
  local gap = 9

  local totalWidth = (6 * buttonWidth) + (5 * gap)
  local startX = (w - totalWidth) / 2
  local y = h - buttonHeight - 12

  for i, label in ipairs(buttons) do
    local x = startX + (i - 1) * (buttonWidth + gap)

    if mx >= x and mx <= x + buttonWidth and my >= y and my <= y + buttonHeight then
      print("Clicked button: " .. label)
      return label
    end
  end
end

return ui

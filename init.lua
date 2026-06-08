-- Function to center the window in the middle 2/3 of the screen
-- hs.hotkey.bind({"ctrl", "alt"}, "pad5", function()
--     local win = hs.window.focusedWindow()  -- Get the currently focused window
--     if not win then return end

--     local screen = win:screen()            -- Get the screen the window is on
--     local max = screen:frame()             -- Get the screen dimensions

--     -- Calculate the new window position and size for the middle 2/3 layout
--     local newWidth = max.w * 2 / 3
--     local newHeight = max.h
--     local newX = max.x + (max.w - newWidth) / 2  -- Center horizontally
--     local newY = max.y                          -- Keep full vertical height

--     -- Set the window's frame to the new size and position
--     win:setFrame(hs.geometry.rect(newX, newY, newWidth, newHeight))
-- end)

function resizeWindow(horizontalStart, horizontalEnd, verticalStart, verticalEnd, widthDenominator, heightDenominator)
    widthDenominator = widthDenominator or 1
    heightDenominator = heightDenominator or 1

    local win = hs.window.focusedWindow()
    if not win then return end

    local screen = win:screen()
    local max = screen:frame()

    local newWidth = max.w * (horizontalEnd - horizontalStart) / widthDenominator
    local newHeight = max.h * (verticalEnd - verticalStart) / heightDenominator
    local newX = max.x + max.w * horizontalStart / widthDenominator
    local newY = max.y + max.h * verticalStart / heightDenominator

    win:setFrame(hs.geometry.rect(newX, newY, newWidth, newHeight))
end

-- Usage examples:
hs.hotkey.bind({"ctrl", "alt"}, "pad1", function() resizeWindow(0, 1, 0, 1, 3) end)  -- Left 1/3
hs.hotkey.bind({"ctrl", "alt"}, "pad2", function() resizeWindow(1, 2, 0, 1, 3) end)  -- Middle 1/3
hs.hotkey.bind({"ctrl", "alt"}, "pad3", function() resizeWindow(2, 3, 0, 1, 3) end)  -- Right 1/3
hs.hotkey.bind({"ctrl", "alt"}, "1", function() resizeWindow(0, 1, 0, 1, 3) end)  -- Left 1/3
hs.hotkey.bind({"ctrl", "alt"}, "2", function() resizeWindow(1, 2, 0, 1, 3) end)  -- Middle 1/3
hs.hotkey.bind({"ctrl", "alt"}, "3", function() resizeWindow(2, 3, 0, 1, 3) end)  -- Right 1/3


hs.hotkey.bind({"ctrl", "alt"}, "pad4", function() resizeWindow(0, 2, 0, 1, 3) end)  -- Left 2/3
hs.hotkey.bind({"ctrl", "alt"}, "pad5", function() resizeWindow(0.5, 2.5, 0, 1, 3) end)  -- Middle 2/3
hs.hotkey.bind({"ctrl", "alt"}, "pad6", function() resizeWindow(1, 3, 0, 1, 3) end)  -- Right 2/3
hs.hotkey.bind({"ctrl", "alt"}, "4", function() resizeWindow(0, 2, 0, 1, 3) end)  -- Left 2/3
hs.hotkey.bind({"ctrl", "alt"}, "5", function() resizeWindow(0.5, 2.5, 0, 1, 3) end)  -- Middle 2/3
hs.hotkey.bind({"ctrl", "alt"}, "6", function() resizeWindow(1, 3, 0, 1, 3) end)  -- Right 2/3
hs.hotkey.bind({"ctrl", "alt"}, "0", function() resizeWindow(0, 2, 0, 1, 3) end)  -- Left 2/3
hs.hotkey.bind({"ctrl", "alt"}, "-", function() resizeWindow(0.5, 2.5, 0, 1, 3) end)  -- Middle 2/3
hs.hotkey.bind({"ctrl", "alt"}, "=", function() resizeWindow(1, 3, 0, 1, 3) end)  -- Right 2/3

hs.hotkey.bind({"ctrl", "alt"}, "left", function() resizeWindow(0, 1, 0, 1, 2) end)  -- Left 1/2
hs.hotkey.bind({"ctrl", "alt"}, "right", function() resizeWindow(1, 2, 0, 1, 2) end)  -- Right 1/2
hs.hotkey.bind({"ctrl", "alt"}, "up", function() resizeWindow(0, 1, 0, 0.5, 1) end)  -- Top 1/2
hs.hotkey.bind({"ctrl", "alt"}, "down", function() resizeWindow(0, 1, 0.5, 1, 1) end)  -- Bottom 1/2
hs.hotkey.bind({"ctrl", "alt"}, "return", function() resizeWindow(0, 1, 0, 1) end)  -- Full screen

hs.hotkey.bind({"ctrl", "alt"}, "pad7", function() resizeWindow(0, 1, 0, 0.2) end)  -- Top 1/5, middle 2/3 width
hs.hotkey.bind({"ctrl", "alt"}, "pad8", function() resizeWindow(0, 1, 0.2, 1) end)  -- Bottom 4/5, middle 2/3 width

-- Cross the non-overlapping part of the portrait screen's right edge.
-- Keep normal crossings unchanged and map blocked crossings by relative height.
local previous

local function logical_size(monitor)
    local width, height = monitor.width, monitor.height
    if monitor.transform % 2 == 1 then
        width, height = height, width
    end
    return width / monitor.scale, height / monitor.scale
end

hl.timer(function()
    local position = hl.get_cursor_pos()
    local hdmi = hl.get_monitor("HDMI-A-1")
    local main = hl.get_monitor("eDP-1")
    local last = previous
    previous = position

    if not position or not last or not hdmi or not main
        or not hdmi.enabled or not main.enabled or hdmi.is_mirror or main.is_mirror then
        return
    end

    local width, height = logical_size(hdmi)
    local _, main_height = logical_size(main)
    local edge = hdmi.x + width

    -- Only the adjoining right edge, approached from inside HDMI.
    if math.abs(edge - main.x) > 1
        or last.x < hdmi.x or last.x >= edge
        or position.x <= last.x or position.x < edge - 1 or position.x >= edge
        or position.y < hdmi.y or position.y >= hdmi.y + height then
        return
    end

    if position.y >= main.y and position.y < main.y + main_height then
        return
    end

    local fraction = (position.y - hdmi.y) / height
    local target = {
        x = main.x + 2,
        y = math.max(main.y, math.min(main.y + main_height - 1, main.y + fraction * main_height)),
    }
    hl.dispatch(hl.dsp.cursor.move(target))
    previous = target
end, { timeout = 16, type = "repeat" })

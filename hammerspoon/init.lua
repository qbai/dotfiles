-- 记录原始亮度
--local originalBrightness = nil
local originalMirror = false

function updateDNS()

    hs.execute("networksetup -setdnsservers 'Wi-Fi' 127.0.0.1 8.8.8.8 8.8.4.4")
    hs.execute("networksetup -setdnsservers 'USB 10/100/1G/2.5G LAN' 127.0.0.1 8.8.8.8 8.8.4.4")
    --[[ --]]
    --hs.execute("networksetup -setdnsservers 'Wi-Fi' 127.0.0.1")
    --hs.execute("networksetup -setdnsservers 'USB 10/100/1G/2.5G LAN' 127.0.0.1")
end

function restartV2rayU_4x()
    --hs.execute("launchctl stop yanue.v2rayu.v2ray-core")
    --hs.timer.usleep(1000000)
    --hs.execute("launchctl start yanue.v2rayu.v2ray-core")

    --[[
    -- 等待 macOS 网络恢复
    --hs.timer.doAfter(5, function()
        local app = hs.application.get("V2rayU")

        -- 如果 V2rayU 正在运行，先退出
        if app then
            app:kill()
        end

        -- 再等待 2 秒后重新启动
        --hs.timer.doAfter(2, function()
            hs.application.open("V2rayU")
        --end)

    --end)
    ]]

    hs.timer.doAfter(3, function()
        hs.execute("pkill -f 'v2ray|V2rayU'")
        hs.application.open("V2rayU")
    end)


end

function updatePF()
    hs.execute("sudo pfctl -a com.apple/myblock -f /etc/pf.anchors/myblock")
    --hs.execute("sudo pfctl -f /etc/pf.conf")
    --hs.execute("sudo pfctl -e")

    --uninstall the anchor
    --hs.execute("sudo pfctl -a com.apple/myblock -F all")
    --check the current anchor
    --hs.execute("sudo pfctl -a com.apple/myblock -sr")
end

function getPhysicalDisplayCount()
    local output = hs.execute("system_profiler SPDisplaysDataType | grep 'Resolution'")
    local count = 0

    for _ in string.gmatch(output, "Resolution") do
        count = count + 1
    end

    return count
end

-- 判断是否镜像模式
function isMirroredMode()
    local logicalCount = #hs.screen.allScreens()
    local physicalCount = getPhysicalDisplayCount()

    --print ("physicalCount ", physicalCount)
    --print ("logicalCount ", logicalCount)
    return (physicalCount > 1 and logicalCount == 1)
end


--[[
-- 获取内建屏
function getInternalDisplayIndex()
    local output = hs.execute("/opt/homebrew/bin/brightness -l")

    for line in output:gmatch("[^\r\n]+") do
        if line:lower():find("built%-in") then
            local index = line:match("display (%d+):")
            return index
        end
    end

    return nil
end

function setInternalBrightness(level)
    local index = getInternalDisplayIndex()
    if index then
        hs.execute("/opt/homebrew/bin/brightness -d " .. index .. " " .. level)
    end
end
]]

-- 将内建屏亮度降低到零
function dimInternalDisplay()
    local script = [[
        tell application "System Events"
            repeat 16 times
                key code 145
            end repeat
        end tell
    ]]

    local ok, result = hs.osascript.applescript(script)
    if not ok then
        hs.alert("AppleScript 执行失败")
    end
end

--[[
function brightenInternalDisplay()
    local script = [[
        tell application "System Events"
            repeat 7 times
                key code 144
            end repeat
        end tell
    ]]
--[[
    local ok, result = hs.osascript.applescript(script)
    if not ok then
        hs.alert("AppleScript 执行失败")
    end
end
]]

-- 主逻辑
local function updateBrightness()

    if isMirroredMode() then
        --[[
        if not originalBrightness then
            originalBrightness = hs.brightness.get()
        end
        hs.brightness.set(0)
        ]]
        originalMirror = true
        dimInternalDisplay()
    else
        --[[
        if originalBrightness then
            hs.brightness.set(originalBrightness)
            originalBrightness = nil
        end
        ]]
        originalMirror = false
        --brightenInternalDisplay()
        hs.brightness.set(42)
    end
end

local function monitorMirror()
    local result = isMirroredMode()

    if (result == originalMirror) then return end

    updateBrightness()
end

-- 监听显示器变化
local screenWatcher = hs.screen.watcher.new(function()
    hs.timer.doAfter(3, monitorMirror) -- 延迟3秒防止系统尚未切换完成
end)

screenWatcher:start()


function caffeineCallback(eventType)
    if eventType == hs.caffeinate.watcher.screensDidWake then

        --restartV2rayU_4x()

        --updateBrightness()
        hs.timer.doAfter(5, updateBrightness)


    end

    --[[
    if eventType == hs.caffeinate.watcher.systemDidWake then
        --print("系统从睡眠中唤醒") sleep
    elseif eventType == hs.caffeinate.watcher.screensDidWake then
        --print("屏幕从休眠中唤醒") hibernation
        updateBrightness()
    elseif eventType == hs.caffeinate.watcher.screensDidSleep then
        --print("屏幕进入休眠")
    end
    --]]
end

--[[
local caffeineWatcher = hs.caffeinate.watcher.new(function()
    hs.timer.doAfter(3, caffeineCallback) -- 延迟3秒防止系统尚未切换完成
end)
]]
local caffeineWatcher = hs.caffeinate.watcher.new(caffeineCallback)

caffeineWatcher:start()


-- 启动时运行一次
updateBrightness()
updateDNS()
--updatePF()


--[[
-- 绑定快捷键测试（可选）
    hs.hotkey.bind({"cmd", "alt", "ctrl"}, "B", function()
    dimInternalDisplay()
end)
]]

-- Command + 5：隐藏当前活动 APP -> 涵盖所有APP
hs.hotkey.bind({"cmd"}, "5", function()
    local app = hs.application.frontmostApplication()

    if app then
        app:hide()
    end
end)

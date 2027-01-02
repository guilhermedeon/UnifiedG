local keyboard = libs.keyboard;
local script = libs.script;
local device = libs.device;
local server = libs.server;
local win = libs.win;

-- Helper for haptic touch feedback (chunk-scoped)
function feedback ()
    pcall(function () device.vibrate(); end);
end

-- Collision-free Windows shutdown scheduler (chunk-scoped)
function schedule_shutdown (seconds)
    script.default("shutdown -a");
    script.default("shutdown -s -t " .. seconds);
    feedback();
    pcall(function ()
        local mins = math.floor(seconds / 60);
        device.toast(string.format("Shutdown set for %d min", mins));
    end);
end

-------------------------------------------------------------------------------
-- Hardware Volume Keys & System Volume
-------------------------------------------------------------------------------

--@help Raise master volume (hardware volume up key)
actions.vol_up = function ()
    keyboard.press("volumeup");
end;

--@help Lower master volume (hardware volume down key)
actions.vol_down = function ()
    keyboard.press("volumedown");
end;

--@help Toggle master mute
actions.mute = function ()
    feedback();
    keyboard.press("volumemute");
end;

-------------------------------------------------------------------------------
-- Tab 1: Main (Essential MPV + Core Sleep Timer)
-------------------------------------------------------------------------------

--@help Toggle play / pause
actions.play_pause = function ()
    feedback();
    keyboard.stroke("space");
end;

--@help Previous playlist item
actions.prev_file = function ()
    feedback();
    keyboard.stroke("shift", ",");
end;

--@help Next playlist item
actions.next_file = function ()
    feedback();
    keyboard.stroke("shift", ".");
end;

--@help Seek backward 5 seconds
actions.seek_back_5 = function ()
    feedback();
    keyboard.stroke("left");
end;

--@help Seek forward 5 seconds
actions.seek_forward_5 = function ()
    feedback();
    keyboard.stroke("right");
end;

--@help Seek backward 1 minute (down arrow)
actions.seek_back_60 = function ()
    feedback();
    keyboard.stroke("down");
end;

--@help Seek forward 1 minute (up arrow)
actions.seek_forward_60 = function ()
    feedback();
    keyboard.stroke("up");
end;

--@help Cycle subtitle track
actions.cycle_sub = function ()
    feedback();
    keyboard.stroke("s");
    pcall(function () device.toast("Cycled subtitle track"); end);
end;

--@help Toggle audio compressor filter (F5)
actions.toggle_compressor = function ()
    feedback();
    keyboard.stroke("f5");
    pcall(function () device.toast("Toggled audio compressor"); end);
end;

--@help Schedule shutdown in 1 hour
actions.timer_1h = function ()
    schedule_shutdown(3600);
end;

--@help Schedule shutdown in 1 hour 30 minutes
actions.timer_1h30m = function ()
    schedule_shutdown(5400);
end;

--@help Schedule shutdown in 2 hours
actions.timer_2h = function ()
    schedule_shutdown(7200);
end;

--@help Cancel scheduled shutdown
actions.abort = function ()
    script.default("shutdown -a");
    feedback();
    pcall(function () device.toast("Shutdown timer cancelled"); end);
end;

-------------------------------------------------------------------------------
-- Tab 2: MPV (Secondary MPV Controls)
-------------------------------------------------------------------------------

--@help Stop playback
actions.stop = function ()
    feedback();
    keyboard.press("mediastop");
    keyboard.stroke("escape");
    keyboard.stroke("q");
end;

--@help Toggle fullscreen mode (Enter per input.conf)
actions.fullscreen = function ()
    feedback();
    keyboard.stroke("enter");
end;

--@help Previous chapter (PGDWN per input.conf)
actions.prev_chapter = function ()
    feedback();
    keyboard.stroke("pagedown");
end;

--@help Next chapter (PGUP per input.conf)
actions.next_chapter = function ()
    feedback();
    keyboard.stroke("pageup");
end;

--@help Focus MPV.NET player desktop window
actions.focus_mpv = function ()
    feedback();
    local ok = pcall(function () win.switchtowait("mpvnet.exe"); end);
    if not ok then
        pcall(function () win.switchto("mpvnet"); end);
    end
    pcall(function () device.toast("Focused MPV window"); end);
end;

--@help Toggle custom shader
actions.toggle_shader = function ()
    feedback();
    keyboard.stroke("g");
end;

--@help Cycle to next audio track (KP7 per input.conf)
actions.cycle_audio = function ()
    feedback();
    keyboard.stroke("num7");
    pcall(function () device.toast("Cycled audio track"); end);
end;

--@help Toggle subtitle visibility (v per input.conf)
actions.toggle_sub_visibility = function ()
    feedback();
    keyboard.stroke("v");
    pcall(function () device.toast("Toggled subtitle visibility"); end);
end;

--@help Decrease subtitle delay by 0.1s (z per input.conf)
actions.sub_delay_down = function ()
    feedback();
    keyboard.stroke("z");
    pcall(function () device.toast("Sub delay -0.1s"); end);
end;

--@help Increase subtitle delay by 0.1s (Shift+Z per input.conf)
actions.sub_delay_up = function ()
    feedback();
    keyboard.stroke("shift", "z");
    pcall(function () device.toast("Sub delay +0.1s"); end);
end;

-------------------------------------------------------------------------------
-- Tab 3: Timer (Extra Shutdown Presets)
-------------------------------------------------------------------------------

--@help Schedule shutdown in 15 minutes
actions.timer_15m = function ()
    schedule_shutdown(900);
end;

--@help Schedule shutdown in 30 minutes
actions.timer_30m = function ()
    schedule_shutdown(1800);
end;

--@help Schedule shutdown in 45 minutes
actions.timer_45m = function ()
    schedule_shutdown(2700);
end;

--@help Schedule shutdown in 2 hours 30 minutes
actions.timer_2h30m = function ()
    schedule_shutdown(9000);
end;

--@help Schedule shutdown in 3 hours
actions.timer_3h = function ()
    schedule_shutdown(10800);
end;

--@help Schedule shutdown in 4 hours
actions.timer_4h = function ()
    schedule_shutdown(14400);
end;

--@help Open dialog to enter custom shutdown duration
actions.prompt_custom = function ()
    feedback();
    server.update({
        type = "input",
        title = "Set Shutdown Timer",
        message = "Enter duration in minutes:",
        text = "45",
        ontap = "set_custom"
    });
end;

--@help Apply custom minutes from input dialog
--@param text:string Duration in minutes
actions.set_custom = function (text)
    local mins = tonumber(text);
    if mins and mins >= 1 and mins <= 1440 and mins == mins then
        schedule_shutdown(math.floor(mins * 60));
    else
        pcall(function () device.toast("Please enter a valid duration (1-1440 min)"); end);
    end
end;

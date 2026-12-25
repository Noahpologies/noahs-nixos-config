{ pkgs, ... }:
{
  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";
    systemd.variables = [ "--all" ];

    extraConfig = ''
      local mod = "SUPER"
      local terminal = "kitty"

      local function run(keys, cmd, opts)
        hl.bind(keys, hl.dsp.exec_cmd(cmd), opts)
      end

      hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })

      hl.on("hyprland.start", function()
        hl.exec_cmd("waybar")
        hl.exec_cmd("awww-daemon")
        hl.exec_cmd("${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1")
        hl.exec_cmd("nm-applet")
        hl.exec_cmd("blueman-applet")
      end)

      -- apps
      run(mod .. " + E", "kitty -e yazi")
      run(mod .. " + S", "steam")
      run(mod .. " + F", "firefox")
      run(mod .. " + O", "obsidian")
      run(mod .. " + Z", "kitty -e drift")
      run(mod .. " + R", "cheese")
      run(mod .. " + W", "waypaper")
      run(mod .. " + Q", terminal)
      run(mod .. " + D", "wofi --show drun")
      run(mod .. " + X", "hyprshot -m region")

      -- general
      hl.bind(mod .. " + C", hl.dsp.window.close())
      hl.bind(mod .. " + M", hl.dsp.exit())
      hl.bind(mod .. " + V", hl.dsp.window.float({ action = "toggle" }))
      hl.bind(mod .. " + P", hl.dsp.window.pseudo())
      hl.bind(mod .. " + J", hl.dsp.layout("togglesplit"))
      hl.bind(mod .. " + A", hl.dsp.window.fullscreen({ mode = "fullscreen" }))

      -- workspaces
      for i = 1, 9 do
        hl.bind(mod .. " + " .. i, hl.dsp.focus({ workspace = i }))
        hl.bind(mod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
      end

      -- focus and move
      for _, dir in ipairs({ "left", "right", "up", "down" }) do
        hl.bind(mod .. " + " .. dir, hl.dsp.focus({ direction = dir }))
        hl.bind(mod .. " + SHIFT + " .. dir, hl.dsp.window.move({ direction = dir }))
      end

      hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
      hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

      -- media keys
      local held = { locked = true, repeating = true }
      run("XF86AudioRaiseVolume", "wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+", held)
      run("XF86AudioLowerVolume", "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-", held)
      run("XF86AudioMute", "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle", held)
      run("XF86MonBrightnessUp", "brightnessctl set 5%+", held)
      run("XF86MonBrightnessDown", "brightnessctl set 5%-", held)
      run("XF86Calculator", "firefox ~/software/desmos-offline/desmos.html", held)

      hl.config({
        animations = { enabled = true },
        decoration = { blur = { enabled = true, size = 6, passes = 3 } },
        input = {
          natural_scroll = false,
          touchpad = { natural_scroll = true },
        },
      })

      hl.curve("myBezier", { type = "bezier", points = { {0.05, 0.9}, {0.1, 1.05} } })
      hl.animation({ leaf = "windows", enabled = true, speed = 7, bezier = "myBezier" })
      hl.animation({ leaf = "windowsOut", enabled = true, speed = 7, bezier = "default", style = "popin 80%" })
      hl.animation({ leaf = "border", enabled = true, speed = 10, bezier = "default" })
      hl.animation({ leaf = "fade", enabled = true, speed = 7, bezier = "default" })
      hl.animation({ leaf = "workspaces", enabled = true, speed = 6, bezier = "default" })

      hl.window_rule({
        name = "waypaper-float",
        match = { class = "^(waypaper)$" },
        float = true, center = true, size = "1000 700", opacity = "0.90",
      })
      hl.window_rule({
        name = "vstar",
        match = { class = "^(org-aavso-tools-vstar-ui-VStar)$" },
        opacity = "0.92 0.92",
      })
      hl.window_rule({
        name = "okular",
        match = { class = "^(org.kde.okular)$" },
        opacity = "0.92 0.92",
      })
    '';
  };
}

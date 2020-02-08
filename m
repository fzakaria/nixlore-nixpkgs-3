From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [19.09] switchboard Sound Settings crashes on open
Date: Sat, 08 Feb 2020 19:00:56 +0000
Message-ID: <79537.c583766591@nixpkgs.nixlore.dev>
In-Reply-To: <79537@nixpkgs.nixlore.dev>
References: <79537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79537#issuecomment-583766591
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace 
```
 G_MESSAGES_DEBUG=all io.elementary.switchboard
(.io.elementary.switchboard-wrapped_:10187): GLib-GIO-DEBUG: 19:58:13.323: desktop_file_dirs_lock: Resetting desktop app info dirs from (null) to /home/user/.config
(.io.elementary.switchboard-wrapped_:10187): GLib-GIO-DEBUG: 19:58:13.366: _g_io_module_get_default: Found default implementation gvfs (GDaemonVfs) for ‘gio-vfs’
(.io.elementary.switchboard-wrapped_:10187): Gtk-DEBUG: 19:58:13.433: Connecting to session manager
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.434: PlugsManager.vala:43: SWITCHBOARD_PLUGS_PATH set to /nix/store/7zpvpbgi86f83hx3q2w8x803bllzr3m2-switchboard-2.3.6-with-plugs/lib/switchboard
** (.io.elementary.switchboard-wrapped_:10187): DEBUG: 19:58:13.436: Plug.vala:113: Activating Applications plug
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.436: PlugsManager.vala:102: personal-pantheon-applications registered
** (.io.elementary.switchboard-wrapped_:10187): DEBUG: 19:58:13.438: Plug.vala:204: Activating Security & Privacy plug
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.439: PlugsManager.vala:102: pantheon-security-privacy registered
** (.io.elementary.switchboard-wrapped_:10187): DEBUG: 19:58:13.443: Plug.vala:99: Activating Notifications plug
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.444: PlugsManager.vala:102: personal-pantheon-notifications registered
** (.io.elementary.switchboard-wrapped_:10187): DEBUG: 19:58:13.462: desktop-plug.vala:118: Activating Desktop plug
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.462: PlugsManager.vala:102: pantheon-desktop registered
** (.io.elementary.switchboard-wrapped_:10187): DEBUG: 19:58:13.464: Plug.vala:70: Activating Bluetooth plug
(.io.elementary.switchboard-wrapped_:10187): GLib-GIO-DEBUG: 19:58:13.465: _g_io_module_get_default: Found default implementation dconf (DConfSettingsBackend) for ‘gsettings-backend’
(.io.elementary.switchboard-wrapped_:10187): dconf-DEBUG: 19:58:13.465: watch_fast: "/io/elementary/desktop/wingpanel/bluetooth/" (establishing: 0, active: 0)
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.466: PlugsManager.vala:102: network-pantheon-bluetooth registered
(.io.elementary.switchboard-wrapped_:10187): dconf-DEBUG: 19:58:13.466: watch_established: "/io/elementary/desktop/wingpanel/bluetooth/" (establishing: 1)
** (.io.elementary.switchboard-wrapped_:10187): DEBUG: 19:58:13.468: Plug.vala:103: Activating Sharing plug
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.468: PlugsManager.vala:102: pantheon-sharing registered
** (.io.elementary.switchboard-wrapped_:10187): DEBUG: 19:58:13.501: Plug.vala:216: Activating Network plug
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.501: PlugsManager.vala:102: pantheon-network registered
** (.io.elementary.switchboard-wrapped_:10187): DEBUG: 19:58:13.721: Plug.vala:259: Activating Online Accounts plug
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.721: PlugsManager.vala:102: network-pantheon-online-accounts registered
** (.io.elementary.switchboard-wrapped_:10187): DEBUG: 19:58:13.723: Plug.vala:284: Activating Date & Time plug
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.723: PlugsManager.vala:102: system-pantheon-datetime registered
** (.io.elementary.switchboard-wrapped_:10187): DEBUG: 19:58:13.725: Plug.vala:170: Activating Accessibility plug
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.726: PlugsManager.vala:102: pantheon-accessibility registered
** (.io.elementary.switchboard-wrapped_:10187): DEBUG: 19:58:13.739: Plug.vala:119: Activating Sound plug
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.740: PlugsManager.vala:102: hardware-pantheon-sound registered
** (.io.elementary.switchboard-wrapped_:10187): DEBUG: 19:58:13.749: Plug.vala:104: Activating Printers plug
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.750: PlugsManager.vala:102: pantheon-printers registered
** (.io.elementary.switchboard-wrapped_:10187): DEBUG: 19:58:13.751: Plug.vala:330: Activating About plug
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.752: PlugsManager.vala:102: system-pantheon-about registered
** (.io.elementary.switchboard-wrapped_:10187): DEBUG: 19:58:13.756: DisplayPlug.vala:124: Activating Display plug
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.756: PlugsManager.vala:102: pantheon-display registered
** (.io.elementary.switchboard-wrapped_:10187): DEBUG: 19:58:13.763: Keyboard.vala:81: Activating Keyboard plug
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.763: PlugsManager.vala:102: hardware-pantheon-keyboard registered
** (.io.elementary.switchboard-wrapped_:10187): DEBUG: 19:58:13.764: Plug.vala:139: Activating Mouse-Touchpad plug
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.765: PlugsManager.vala:102: pantheon-mouse-touchpad registered
** (.io.elementary.switchboard-wrapped_:10187): DEBUG: 19:58:13.767: Plug.vala:84: Activating Power plug
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.767: PlugsManager.vala:102: system-pantheon-power registered
(.io.elementary.switchboard-wrapped_:10187): dconf-DEBUG: 19:58:13.767: watch_fast: "/io/elementary/switchboard/preferences/" (establishing: 0, active: 0)
(.io.elementary.switchboard-wrapped_:10187): dconf-DEBUG: 19:58:13.767: watch_established: "/io/elementary/switchboard/preferences/" (establishing: 1)
(.io.elementary.switchboard-wrapped_:10187): dconf-DEBUG: 19:58:13.792: watch_fast: "/io/elementary/switchboard/saved-state/" (establishing: 0, active: 0)
(.io.elementary.switchboard-wrapped_:10187): dconf-DEBUG: 19:58:13.792: watch_established: "/io/elementary/switchboard/saved-state/" (establishing: 1)
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.998: PlugsSearch.vala:59: plugsSearch: add open window: defaults 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:60: plugsSearch: add ui elements: Applications → Default Application 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:61: plugsSearch: add plug name: Applications 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:59: plugsSearch: add open window: defaults 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:60: plugsSearch: add ui elements: Applications → Default Apps 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:61: plugsSearch: add plug name: Applications 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:59: plugsSearch: add open window: defaults 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:60: plugsSearch: add ui elements: Applications → Default → Calendar 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:61: plugsSearch: add plug name: Applications 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:59: plugsSearch: add open window: defaults 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:60: plugsSearch: add ui elements: Applications → Default → Email Client 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:61: plugsSearch: add plug name: Applications 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:59: plugsSearch: add open window: defaults 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:60: plugsSearch: add ui elements: Applications → Default → File Browser 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:61: plugsSearch: add plug name: Applications 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:59: plugsSearch: add open window: defaults 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:60: plugsSearch: add ui elements: Applications → Default → Image Viewer 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:61: plugsSearch: add plug name: Applications 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:59: plugsSearch: add open window: defaults 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:60: plugsSearch: add ui elements: Applications → Default → Music Player 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:61: plugsSearch: add plug name: Applications 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:59: plugsSearch: add open window: defaults 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:60: plugsSearch: add ui elements: Applications → Default → Text Editor 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:61: plugsSearch: add plug name: Applications 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:59: plugsSearch: add open window: defaults 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:60: plugsSearch: add ui elements: Applications → Default → Video Player 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:61: plugsSearch: add plug name: Applications 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:59: plugsSearch: add open window: defaults 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:60: plugsSearch: add ui elements: Applications → Default → Web Browser 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:61: plugsSearch: add plug name: Applications 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:13.999: PlugsSearch.vala:59: plugsSearch: add open window: startup 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.000: PlugsSearch.vala:60: plugsSearch: add ui elements: Applications → Startup 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.000: PlugsSearch.vala:61: plugsSearch: add plug name: Applications 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.001: PlugsSearch.vala:59: plugsSearch: add open window: firewall 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.001: PlugsSearch.vala:60: plugsSearch: add ui elements: Security & Privacy → Firewall 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.001: PlugsSearch.vala:61: plugsSearch: add plug name: Security & Privacy 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.001: PlugsSearch.vala:59: plugsSearch: add open window: tracking 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.001: PlugsSearch.vala:60: plugsSearch: add ui elements: Security & Privacy → History 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.001: PlugsSearch.vala:61: plugsSearch: add plug name: Security & Privacy 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.001: PlugsSearch.vala:59: plugsSearch: add open window: tracking 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.001: PlugsSearch.vala:60: plugsSearch: add ui elements: Security & Privacy → History → Clear History 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.001: PlugsSearch.vala:61: plugsSearch: add plug name: Security & Privacy 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.001: PlugsSearch.vala:59: plugsSearch: add open window: housekeeping 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.001: PlugsSearch.vala:60: plugsSearch: add ui elements: Security & Privacy → Housekeeping 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.001: PlugsSearch.vala:61: plugsSearch: add plug name: Security & Privacy 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.002: PlugsSearch.vala:59: plugsSearch: add open window: housekeeping 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.002: PlugsSearch.vala:60: plugsSearch: add ui elements: Security & Privacy → Housekeeping → Automatically delete old temporary files 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.002: PlugsSearch.vala:61: plugsSearch: add plug name: Security & Privacy 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.002: PlugsSearch.vala:59: plugsSearch: add open window: housekeeping 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.002: PlugsSearch.vala:60: plugsSearch: add ui elements: Security & Privacy → Housekeeping → Automatically delete old trashed files 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.002: PlugsSearch.vala:61: plugsSearch: add plug name: Security & Privacy 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.002: PlugsSearch.vala:59: plugsSearch: add open window: housekeeping 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.002: PlugsSearch.vala:60: plugsSearch: add ui elements: Security & Privacy → Housekeeping → Number of days to keep trashed and temporary files 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.002: PlugsSearch.vala:61: plugsSearch: add plug name: Security & Privacy 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.002: PlugsSearch.vala:59: plugsSearch: add open window: location 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.002: PlugsSearch.vala:60: plugsSearch: add ui elements: Security & Privacy → Location Services 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.002: PlugsSearch.vala:61: plugsSearch: add plug name: Security & Privacy 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.002: PlugsSearch.vala:59: plugsSearch: add open window: locking 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.002: PlugsSearch.vala:60: plugsSearch: add ui elements: Security & Privacy → Locking 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.002: PlugsSearch.vala:61: plugsSearch: add plug name: Security & Privacy 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.002: PlugsSearch.vala:59: plugsSearch: add open window: tracking 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.002: PlugsSearch.vala:60: plugsSearch: add ui elements: Security & Privacy → Locking → Lock after sceen turns off 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.002: PlugsSearch.vala:61: plugsSearch: add plug name: Security & Privacy 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.002: PlugsSearch.vala:59: plugsSearch: add open window: tracking 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.002: PlugsSearch.vala:60: plugsSearch: add ui elements: Security & Privacy → Locking → Lock on sleep 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.002: PlugsSearch.vala:61: plugsSearch: add plug name: Security & Privacy 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.003: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.003: PlugsSearch.vala:60: plugsSearch: add ui elements: Notifications → Bubbles 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.003: PlugsSearch.vala:61: plugsSearch: add plug name: Notifications 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.003: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.003: PlugsSearch.vala:60: plugsSearch: add ui elements: Notifications → Do Not Disturb 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.003: PlugsSearch.vala:61: plugsSearch: add plug name: Notifications 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.003: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.003: PlugsSearch.vala:60: plugsSearch: add ui elements: Notifications → Notifications Center 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.003: PlugsSearch.vala:61: plugsSearch: add plug name: Notifications 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.003: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.003: PlugsSearch.vala:60: plugsSearch: add ui elements: Notifications → Sound 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.003: PlugsSearch.vala:61: plugsSearch: add plug name: Notifications 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.003: PlugsSearch.vala:59: plugsSearch: add open window: appearance 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.003: PlugsSearch.vala:60: plugsSearch: add ui elements: Desktop → Appearance 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.003: PlugsSearch.vala:61: plugsSearch: add plug name: Desktop 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.003: PlugsSearch.vala:59: plugsSearch: add open window: dock 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.003: PlugsSearch.vala:60: plugsSearch: add ui elements: Desktop → Dock 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.003: PlugsSearch.vala:61: plugsSearch: add plug name: Desktop 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.004: PlugsSearch.vala:59: plugsSearch: add open window: dock 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.004: PlugsSearch.vala:60: plugsSearch: add ui elements: Desktop → Dock → Display 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.004: PlugsSearch.vala:61: plugsSearch: add plug name: Desktop 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.004: PlugsSearch.vala:59: plugsSearch: add open window: dock 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.004: PlugsSearch.vala:60: plugsSearch: add ui elements: Desktop → Dock → Hide Mode 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.004: PlugsSearch.vala:61: plugsSearch: add plug name: Desktop 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.004: PlugsSearch.vala:59: plugsSearch: add open window: dock 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.004: PlugsSearch.vala:60: plugsSearch: add ui elements: Desktop → Dock → Icon Size 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.004: PlugsSearch.vala:61: plugsSearch: add plug name: Desktop 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.004: PlugsSearch.vala:59: plugsSearch: add open window: dock 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.004: PlugsSearch.vala:60: plugsSearch: add ui elements: Desktop → Dock → Pressure reveal 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.004: PlugsSearch.vala:61: plugsSearch: add plug name: Desktop 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.004: PlugsSearch.vala:59: plugsSearch: add open window: hotc 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.004: PlugsSearch.vala:60: plugsSearch: add ui elements: Desktop → Hot Corners 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.004: PlugsSearch.vala:61: plugsSearch: add plug name: Desktop 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.004: PlugsSearch.vala:59: plugsSearch: add open window: wallpaper 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.004: PlugsSearch.vala:60: plugsSearch: add ui elements: Desktop → Wallpaper 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.004: PlugsSearch.vala:61: plugsSearch: add plug name: Desktop 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.004: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.004: PlugsSearch.vala:60: plugsSearch: add ui elements: Network → Airplane Mode 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.004: PlugsSearch.vala:61: plugsSearch: add plug name: Network 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.004: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.004: PlugsSearch.vala:60: plugsSearch: add ui elements: Network → Ethernet 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.004: PlugsSearch.vala:61: plugsSearch: add plug name: Network 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.004: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.005: PlugsSearch.vala:60: plugsSearch: add ui elements: Network → Hotspot 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.005: PlugsSearch.vala:61: plugsSearch: add plug name: Network 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.005: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.005: PlugsSearch.vala:60: plugsSearch: add ui elements: Network → IP Address 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.005: PlugsSearch.vala:61: plugsSearch: add plug name: Network 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.005: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.005: PlugsSearch.vala:60: plugsSearch: add ui elements: Network → LAN 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.005: PlugsSearch.vala:61: plugsSearch: add plug name: Network 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.005: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.005: PlugsSearch.vala:60: plugsSearch: add ui elements: Network → Proxy 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.005: PlugsSearch.vala:61: plugsSearch: add plug name: Network 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.005: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.005: PlugsSearch.vala:60: plugsSearch: add ui elements: Network → VPN 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.005: PlugsSearch.vala:61: plugsSearch: add plug name: Network 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.005: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.005: PlugsSearch.vala:60: plugsSearch: add ui elements: Network → WLAN 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.005: PlugsSearch.vala:61: plugsSearch: add plug name: Network 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.005: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.005: PlugsSearch.vala:60: plugsSearch: add ui elements: Network → Wi-Fi 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.005: PlugsSearch.vala:61: plugsSearch: add plug name: Network 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.005: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.005: PlugsSearch.vala:60: plugsSearch: add ui elements: Network → Wireless 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.006: PlugsSearch.vala:61: plugsSearch: add plug name: Network 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.006: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.006: PlugsSearch.vala:60: plugsSearch: add ui elements: Date & Time → Network Time 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.006: PlugsSearch.vala:61: plugsSearch: add plug name: Date & Time 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.006: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.006: PlugsSearch.vala:60: plugsSearch: add ui elements: Date & Time → Show week numbers 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.006: PlugsSearch.vala:61: plugsSearch: add plug name: Date & Time 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.006: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.006: PlugsSearch.vala:60: plugsSearch: add ui elements: Date & Time → Time Format 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.006: PlugsSearch.vala:61: plugsSearch: add plug name: Date & Time 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.006: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.006: PlugsSearch.vala:60: plugsSearch: add ui elements: Date & Time → Time Zone 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.006: PlugsSearch.vala:61: plugsSearch: add plug name: Date & Time 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Accessibility Features 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:59: plugsSearch: add open window: Audio 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Audio 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:59: plugsSearch: add open window: Audio 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Audio → Audio descriptions 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:59: plugsSearch: add open window: Audio 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Audio → Flash screen 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:59: plugsSearch: add open window: Audio 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Audio → Screen Reader 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:59: plugsSearch: add open window: Audio 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Audio → Visual Alerts 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:59: plugsSearch: add open window: Audio 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Audio → keyboard shortcut 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:59: plugsSearch: add open window: Clicking 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Clicking 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:59: plugsSearch: add open window: Clicking 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Clicking → Click when the cursor hovers 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:59: plugsSearch: add open window: Clicking 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Clicking → Double-click speed 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:59: plugsSearch: add open window: Clicking 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Clicking → Hold primary button to trigger secondary click 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:59: plugsSearch: add open window: Clicking 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.007: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Clicking → Hover click delay 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:59: plugsSearch: add open window: Clicking 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Clicking → Motion threshold 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:59: plugsSearch: add open window: Clicking 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Clicking → Simulated secondary click delay 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:59: plugsSearch: add open window: Display 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Display 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:59: plugsSearch: add open window: Display 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Display → Font size 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:59: plugsSearch: add open window: Display 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Display → High contrast theme 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:59: plugsSearch: add open window: Display 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Display → Panel transparency 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:59: plugsSearch: add open window: Display 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Display → Text size 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:59: plugsSearch: add open window: General 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → General → Animations 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:59: plugsSearch: add open window: Audio 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Hearing 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:59: plugsSearch: add open window: Keyboard 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Keyboard 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:59: plugsSearch: add open window: Keyboard 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Keyboard → Beep when a lock key is pressed 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:59: plugsSearch: add open window: Keyboard 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Keyboard → Beep when a modifier key is pressed 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.008: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:59: plugsSearch: add open window: Keyboard 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Keyboard → Use modifier keys in sequence (sticky keys) 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:59: plugsSearch: add open window: Pointing 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Pointing 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:59: plugsSearch: add open window: Pointing 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Pointing → Control pointer using keypad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:59: plugsSearch: add open window: Pointing 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Pointing → Cursor speed 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:59: plugsSearch: add open window: Pointing 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Pointing → Keypad Control 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:59: plugsSearch: add open window: Typing 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Typing 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:59: plugsSearch: add open window: Typing 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Typing → Beep when a key is accepted 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:59: plugsSearch: add open window: Typing 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Typing → Beep when a key is pressed 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:59: plugsSearch: add open window: Typing 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Typing → Beep when a key is rejected 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:59: plugsSearch: add open window: Typing 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Typing → Delay between key presses (slow keys) 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:59: plugsSearch: add open window: Typing 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Typing → Fast Typing 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:59: plugsSearch: add open window: Typing 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Typing → Fast Typing Delay length 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.009: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:59: plugsSearch: add open window: Typing 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Typing → Ignore fast duplicate keypresses (bounce keys) 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:59: plugsSearch: add open window: Typing 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Typing → On-screen keyboard 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:59: plugsSearch: add open window: Typing 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Typing → Typing Delay length 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:59: plugsSearch: add open window: Typing 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:60: plugsSearch: add ui elements: Universal Access → Typing → Typing Delays 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:61: plugsSearch: add plug name: Universal Access 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:59: plugsSearch: add open window: input 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:60: plugsSearch: add ui elements: Sound → Input 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:61: plugsSearch: add plug name: Sound 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:59: plugsSearch: add open window: input 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:60: plugsSearch: add ui elements: Sound → Input → Device 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:61: plugsSearch: add plug name: Sound 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:59: plugsSearch: add open window: input 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:60: plugsSearch: add ui elements: Sound → Input → Enable 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:61: plugsSearch: add plug name: Sound 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:59: plugsSearch: add open window: input 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:60: plugsSearch: add ui elements: Sound → Input → Port 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:61: plugsSearch: add plug name: Sound 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:59: plugsSearch: add open window: input 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.010: PlugsSearch.vala:60: plugsSearch: add ui elements: Sound → Input → Volume 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.011: PlugsSearch.vala:61: plugsSearch: add plug name: Sound 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.011: PlugsSearch.vala:59: plugsSearch: add open window: output 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.011: PlugsSearch.vala:60: plugsSearch: add ui elements: Sound → Output 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.011: PlugsSearch.vala:61: plugsSearch: add plug name: Sound 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.011: PlugsSearch.vala:59: plugsSearch: add open window: output 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.011: PlugsSearch.vala:60: plugsSearch: add ui elements: Sound → Output → Balance 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.011: PlugsSearch.vala:61: plugsSearch: add plug name: Sound 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.011: PlugsSearch.vala:59: plugsSearch: add open window: output 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.011: PlugsSearch.vala:60: plugsSearch: add ui elements: Sound → Output → Device 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.011: PlugsSearch.vala:61: plugsSearch: add plug name: Sound 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.011: PlugsSearch.vala:59: plugsSearch: add open window: output 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.011: PlugsSearch.vala:60: plugsSearch: add ui elements: Sound → Output → Event Sounds 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.011: PlugsSearch.vala:61: plugsSearch: add plug name: Sound 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.011: PlugsSearch.vala:59: plugsSearch: add open window: output 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.011: PlugsSearch.vala:60: plugsSearch: add ui elements: Sound → Output → Port 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.011: PlugsSearch.vala:61: plugsSearch: add plug name: Sound 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.011: PlugsSearch.vala:59: plugsSearch: add open window: output 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.011: PlugsSearch.vala:60: plugsSearch: add ui elements: Sound → Output → Volume 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.011: PlugsSearch.vala:61: plugsSearch: add plug name: Sound 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.018: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.018: PlugsSearch.vala:60: plugsSearch: add ui elements: About → Report Problems 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.018: PlugsSearch.vala:61: plugsSearch: add plug name: About 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.018: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.018: PlugsSearch.vala:60: plugsSearch: add ui elements: About → Restore Default Settings 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.018: PlugsSearch.vala:61: plugsSearch: add plug name: About 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:60: plugsSearch: add ui elements: About → Suggest Translation 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:61: plugsSearch: add plug name: About 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:60: plugsSearch: add ui elements: About → System Information 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:61: plugsSearch: add plug name: About 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:59: plugsSearch: add open window: night-light 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:60: plugsSearch: add ui elements: Displays → Night Light 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:61: plugsSearch: add plug name: Displays 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:59: plugsSearch: add open window: night-light 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:60: plugsSearch: add ui elements: Displays → Night Light → Color temperature 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:61: plugsSearch: add plug name: Displays 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:59: plugsSearch: add open window: night-light 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:60: plugsSearch: add ui elements: Displays → Night Light → Schedule 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:61: plugsSearch: add plug name: Displays 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:60: plugsSearch: add ui elements: Displays → Primary display 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:61: plugsSearch: add plug name: Displays 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:60: plugsSearch: add ui elements: Displays → Rotation lock 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:61: plugsSearch: add plug name: Displays 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:60: plugsSearch: add ui elements: Displays → Scaling factor 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:61: plugsSearch: add plug name: Displays 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:60: plugsSearch: add ui elements: Displays → Screen Resolution 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:61: plugsSearch: add plug name: Displays 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:60: plugsSearch: add ui elements: Displays → Screen Rotation 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:61: plugsSearch: add plug name: Displays 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:60: plugsSearch: add ui elements: Displays → Screen mirroring 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:61: plugsSearch: add plug name: Displays 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:59: plugsSearch: add open window: Behavior 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:60: plugsSearch: add ui elements: Keyboard → Behavior 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:61: plugsSearch: add plug name: Keyboard 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:59: plugsSearch: add open window: Behavior 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:60: plugsSearch: add ui elements: Keyboard → Behavior → Cursor Blinking 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:61: plugsSearch: add plug name: Keyboard 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:59: plugsSearch: add open window: Behavior 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:60: plugsSearch: add ui elements: Keyboard → Behavior → Repeat Keys 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.019: PlugsSearch.vala:61: plugsSearch: add plug name: Keyboard 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:59: plugsSearch: add open window: Layout 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:60: plugsSearch: add ui elements: Keyboard → Layout 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:61: plugsSearch: add plug name: Keyboard 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:59: plugsSearch: add open window: Layout 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:60: plugsSearch: add ui elements: Keyboard → Layout → Caps Lock behavior 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:61: plugsSearch: add plug name: Keyboard 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:59: plugsSearch: add open window: Layout 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:60: plugsSearch: add ui elements: Keyboard → Layout → Compose Key 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:61: plugsSearch: add plug name: Keyboard 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:59: plugsSearch: add open window: Layout 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:60: plugsSearch: add ui elements: Keyboard → Layout → Switch layout 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:61: plugsSearch: add plug name: Keyboard 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:59: plugsSearch: add open window: Layout 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:60: plugsSearch: add ui elements: Keyboard → Layout → ⌘ key behavior 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:61: plugsSearch: add plug name: Keyboard 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:59: plugsSearch: add open window: Shortcuts 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:60: plugsSearch: add ui elements: Keyboard → Shortcuts 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:61: plugsSearch: add plug name: Keyboard 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:59: plugsSearch: add open window: general 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:60: plugsSearch: add ui elements: Mouse & Touchpad → Control pointer using keypad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:61: plugsSearch: add plug name: Mouse & Touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:59: plugsSearch: add open window: general 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:60: plugsSearch: add ui elements: Mouse & Touchpad → Keypad pointer speed 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:61: plugsSearch: add plug name: Mouse & Touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:59: plugsSearch: add open window: general 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:60: plugsSearch: add ui elements: Mouse & Touchpad → Long-press length 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:61: plugsSearch: add plug name: Mouse & Touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:59: plugsSearch: add open window: general 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:60: plugsSearch: add ui elements: Mouse & Touchpad → Long-press secondary click 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:61: plugsSearch: add plug name: Mouse & Touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:59: plugsSearch: add open window: general 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:60: plugsSearch: add ui elements: Mouse & Touchpad → Middle click paste 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:61: plugsSearch: add plug name: Mouse & Touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.020: PlugsSearch.vala:59: plugsSearch: add open window: mouse 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:60: plugsSearch: add ui elements: Mouse & Touchpad → Mouse 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:61: plugsSearch: add plug name: Mouse & Touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:59: plugsSearch: add open window: mouse 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:60: plugsSearch: add ui elements: Mouse & Touchpad → Mouse → Natural scrolling 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:61: plugsSearch: add plug name: Mouse & Touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:59: plugsSearch: add open window: mouse 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:60: plugsSearch: add ui elements: Mouse & Touchpad → Mouse → Pointer acceleration 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:61: plugsSearch: add plug name: Mouse & Touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:59: plugsSearch: add open window: mouse 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:60: plugsSearch: add ui elements: Mouse & Touchpad → Mouse → Pointer speed 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:61: plugsSearch: add plug name: Mouse & Touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:59: plugsSearch: add open window: general 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:60: plugsSearch: add ui elements: Mouse & Touchpad → Primary button 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:61: plugsSearch: add plug name: Mouse & Touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:59: plugsSearch: add open window: general 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:60: plugsSearch: add ui elements: Mouse & Touchpad → Reveal pointer 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:61: plugsSearch: add plug name: Mouse & Touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:59: plugsSearch: add open window: touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:60: plugsSearch: add ui elements: Mouse & Touchpad → Touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:61: plugsSearch: add plug name: Mouse & Touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:59: plugsSearch: add open window: touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:60: plugsSearch: add ui elements: Mouse & Touchpad → Touchpad → Ignore when mouse is connected 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:61: plugsSearch: add plug name: Mouse & Touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:59: plugsSearch: add open window: touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:60: plugsSearch: add ui elements: Mouse & Touchpad → Touchpad → Ignore while typing 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:61: plugsSearch: add plug name: Mouse & Touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:59: plugsSearch: add open window: touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:60: plugsSearch: add ui elements: Mouse & Touchpad → Touchpad → Natural scrolling 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:61: plugsSearch: add plug name: Mouse & Touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:59: plugsSearch: add open window: touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:60: plugsSearch: add ui elements: Mouse & Touchpad → Touchpad → Physical clicking 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:61: plugsSearch: add plug name: Mouse & Touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:59: plugsSearch: add open window: touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:60: plugsSearch: add ui elements: Mouse & Touchpad → Touchpad → Pointer speed 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.021: PlugsSearch.vala:61: plugsSearch: add plug name: Mouse & Touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:59: plugsSearch: add open window: touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:60: plugsSearch: add ui elements: Mouse & Touchpad → Touchpad → Scrolling 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:61: plugsSearch: add plug name: Mouse & Touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:59: plugsSearch: add open window: touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:60: plugsSearch: add ui elements: Mouse & Touchpad → Touchpad → Tap to click 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:61: plugsSearch: add plug name: Mouse & Touchpad 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:60: plugsSearch: add ui elements: Power → Automatic brightness adjustment 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:61: plugsSearch: add plug name: Power 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:60: plugsSearch: add ui elements: Power → Dim display 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:61: plugsSearch: add plug name: Power 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:60: plugsSearch: add ui elements: Power → Display brightness 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:61: plugsSearch: add plug name: Power 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:60: plugsSearch: add ui elements: Power → Display inactive 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:61: plugsSearch: add plug name: Power 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:60: plugsSearch: add ui elements: Power → Docked lid close 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:61: plugsSearch: add plug name: Power 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:60: plugsSearch: add ui elements: Power → Inactive display off 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:61: plugsSearch: add plug name: Power 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:60: plugsSearch: add ui elements: Power → Lid close 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:61: plugsSearch: add plug name: Power 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:60: plugsSearch: add ui elements: Power → Power button 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:61: plugsSearch: add plug name: Power 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.022: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.023: PlugsSearch.vala:60: plugsSearch: add ui elements: Power → Suspend button 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.023: PlugsSearch.vala:61: plugsSearch: add plug name: Power 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.023: PlugsSearch.vala:59: plugsSearch: add open window:  
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.023: PlugsSearch.vala:60: plugsSearch: add ui elements: Power → Suspend inactive 
(.io.elementary.switchboard-wrapped_:10187): switchboard-DEBUG: 19:58:14.023: PlugsSearch.vala:61: plugsSearch: add plug name: Power 
(.io.elementary.switchboard-wrapped_:10187): dconf-DEBUG: 19:58:14.111: change_fast
(.io.elementary.switchboard-wrapped_:10187): dconf-DEBUG: 19:58:14.111: change_notify: /io/elementary/switchboard/saved-state/window-maximized
(.io.elementary.switchboard-wrapped_:10187): dconf-DEBUG: 19:58:14.111: change_fast
(.io.elementary.switchboard-wrapped_:10187): dconf-DEBUG: 19:58:14.111: change_notify: /io/elementary/switchboard/saved-state/window-size
(.io.elementary.switchboard-wrapped_:10187): dconf-DEBUG: 19:58:14.113: change_fast
(.io.elementary.switchboard-wrapped_:10187): dconf-DEBUG: 19:58:14.113: change_notify: /io/elementary/switchboard/saved-state/window-position
```

```
 coredumpctl gdb
           PID: 1186 (.io.elementary.)
           UID: 1000 (user)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Sat 2020-02-08 19:54:26 CET (5min ago)
  Command Line: /nix/store/n1hw4iaqp84ny821ss59as19qkjx0m22-cerbere-2.5.0/libexec/io.elementary.cerbere
    Executable: /nix/store/n1hw4iaqp84ny821ss59as19qkjx0m22-cerbere-2.5.0/libexec/.io.elementary.cerbere-wrapped
 Control Group: /user.slice/user-1000.slice/session-2.scope
          Unit: session-2.scope
         Slice: user-1000.slice
       Session: 2
     Owner UID: 1000 (user)
       Boot ID: e390394672b646b0a25dbc2307f9f69f
    Machine ID: 5d508b098c2e471eb4bf80d34a7cb840
      Hostname: nixos
       Storage: /var/lib/systemd/coredump/core.\x2eio\x2eelementary\x2e.1000.e390394672b646b0a25dbc2307f9f69f.1186.1581188066000000000000.lz4
       Message: Process 1186 (.io.elementary.) of user 1000 dumped core.

Failed to invoke gdb: No such file or directory
```

The only Pantheon specific thing I have in my config is:
```
  services.xserver.desktopManager = {
    pantheon.enable = true;
    };
```

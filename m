From: "jrgiacone" <jrgiacone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] polychromatic: init at 0.7.3
Date: Thu, 28 Apr 2022 03:29:23 +0000
Message-ID: <82609.c1111703990@nixpkgs.nixlore.dev>
In-Reply-To: <82609@nixpkgs.nixlore.dev>
References: <82609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82609#issuecomment-1111703990
X-GitHub-Login: jrgiacone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only Issue I get building is getting the tray working, otherwise everything works great! @evanjs 

running polychromatic-tray-applet -v , equals this

Creating menus...
/nix/store/6x184iwmpsr1x0hn5wqx2hipjmfqmjy6-polychromatic/bin/..polychromatic-tray-applet-wrapped-wrapped:225: DeprecationWarning: Gtk.ImageMenuItem.set_image is deprecated
  item.set_image(img)            # GTK3: Deprecated, no replacement!
- Razer Mouse Dock
- Razer Viper Ultimate (Wireless)
Finished setting up applet.

(.polychromatic-tray-applet-wrapped:220359): Gdk-CRITICAL **: 20:33:41.389: gdk_window_thaw_toplevel_updates: assertion 'window->update_and_descendants_freeze_count > 0' failed

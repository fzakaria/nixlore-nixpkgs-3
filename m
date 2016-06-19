From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
Date: Sun, 19 Jun 2016 05:17:24 +0000
Message-ID: <16327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16327
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error output by Gtk applications.

``` shell
 $ echo $XDG_CONFIG_DIRS

/home/netsu/.nix-profile/etc/xdg:/nix/var/nix/profiles/default/etc/xdg:/run/current-system/sw/etc/xdg

 $ tree /run/current-system/sw/etc/xdg/                                                  

/run/current-system/sw/etc/xdg/
├── autostart
│   ├── pulseaudio.desktop -> /nix/store/b8f56ikl1bvgg5va62p6cj7hgshjp6c9-pulseaudio-8.0/etc/xdg/autostart/pulseaudio.desktop
│   └── wicd-tray.desktop -> /nix/store/2ijqyvnms7j9h1fmn798g27igicm5p54-wicd-1.7.2.4/etc/xdg/autostart/wicd-tray.desktop
└── systemd -> /nix/store/d1w81dnv8wr55hwhwxdawwwx40f75ykx-systemd-230/etc/xdg/systemd

2 directories, 2 files

 $ tree /nix/store/0kq005z0cc5bfjais88ma92ycwrfwwxq-at-spi2-core-2.20.1/etc/xdg          

/nix/store/0kq005z0cc5bfjais88ma92ycwrfwwxq-at-spi2-core-2.20.1/etc/xdg
└── autostart
    └── at-spi-dbus-bus.desktop

1 directory, 1 file
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16327

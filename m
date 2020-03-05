From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appstream-glib: 0.7.16 -> 0.7.17
Date: Thu, 05 Mar 2020 23:18:50 +0000
Message-ID: <81731.r369981798@nixpkgs.nixlore.dev>
In-Reply-To: <81731@nixpkgs.nixlore.dev>
References: <81731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81731#pullrequestreview-369981798
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

regression in `gnome3.geary`

```
[66 built (1 failed), 247 copied (2530.8 MiB), 227.0 MiB DL]
error: build of '/nix/store/ryvhbav93rsb42yppcp13qcylza5jqzi-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/81731
1 package failed to build:
gnome3.geary

43 package built:
akira-unstable appstream-glib celluloid cozy deja-dup discover drawing empathy envelope feedreader flatpak flatpak-builder gnome-builder gnome-firmware-updater gnome-multi-writer gnome-tour gnome3.cheese gnome3.devhelp gnome3.gnome-contacts gnome3.gnome-control-center gnome3.gnome-dictionary gnome3.gnome-klotski gnome3.gnome-music gnome3.gnome-screenshot gnome3.gnome-software gnome3.gpaste gnome3.lightsoff gnome3.polari gnome3.pomodoro ibus-engines.hangul lollypop pantheon.appcenter pantheon.elementary-calendar pantheon.sideload parlatype peek piper pithos transmission-remote-gtk uberwriter xdg-desktop-portal xdg-desktop-portal-gtk zathura
```

cc @worldofpeace

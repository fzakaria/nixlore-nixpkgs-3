From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-dock: 0.8.0 -> 0.8.1
Date: Thu, 20 Sep 2018 18:32:37 +0000
Message-ID: <47027.c423287603@nixpkgs.nixlore.dev>
In-Reply-To: <47027@nixpkgs.nixlore.dev>
References: <47027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47027#issuecomment-423287603
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47027&attempt_id=e4f8287a-ddab-4c17-93ee-f772ba3c42cb)

Attempted: latte-dock

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/z4rw1c5i87pwjhp5xxbzd6rhpqfg48kc-latte-dock-0.8.1
shrinking /nix/store/z4rw1c5i87pwjhp5xxbzd6rhpqfg48kc-latte-dock-0.8.1/bin/latte-dock
shrinking /nix/store/z4rw1c5i87pwjhp5xxbzd6rhpqfg48kc-latte-dock-0.8.1/lib/qt-5.11/plugins/plasma_containmentactions_lattecontextmenu.so
shrinking /nix/store/z4rw1c5i87pwjhp5xxbzd6rhpqfg48kc-latte-dock-0.8.1/lib/qt-5.11/qml/org/kde/latte/liblattedockplugin.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z4rw1c5i87pwjhp5xxbzd6rhpqfg48kc-latte-dock-0.8.1/lib  /nix/store/z4rw1c5i87pwjhp5xxbzd6rhpqfg48kc-latte-dock-0.8.1/bin
patching script interpreter paths in /nix/store/z4rw1c5i87pwjhp5xxbzd6rhpqfg48kc-latte-dock-0.8.1
checking for references to /build in /nix/store/z4rw1c5i87pwjhp5xxbzd6rhpqfg48kc-latte-dock-0.8.1...
postPatchMkspecs
postPatchMkspecs
```

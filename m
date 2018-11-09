From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-dock: 0.8.1 -> 0.8.2
Date: Fri, 09 Nov 2018 20:52:57 +0000
Message-ID: <50059.c437491720@nixpkgs.nixlore.dev>
In-Reply-To: <50059@nixpkgs.nixlore.dev>
References: <50059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50059#issuecomment-437491720
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50059&attempt_id=5ca5cf56-3d4e-44ff-a994-fdc6645f89f3)

Attempted: latte-dock

Partial log (click to expand)
```
shrinking /nix/store/y33v0d88mjzvgkpznvd1i4zm4dq57lv6-latte-dock-0.8.2/bin/latte-dock
shrinking /nix/store/y33v0d88mjzvgkpznvd1i4zm4dq57lv6-latte-dock-0.8.2/lib/qt-5.11/plugins/plasma_containmentactions_lattecontextmenu.so
shrinking /nix/store/y33v0d88mjzvgkpznvd1i4zm4dq57lv6-latte-dock-0.8.2/lib/qt-5.11/qml/org/kde/latte/liblattedockplugin.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y33v0d88mjzvgkpznvd1i4zm4dq57lv6-latte-dock-0.8.2/lib  /nix/store/y33v0d88mjzvgkpznvd1i4zm4dq57lv6-latte-dock-0.8.2/bin
patching script interpreter paths in /nix/store/y33v0d88mjzvgkpznvd1i4zm4dq57lv6-latte-dock-0.8.2
checking for references to /build in /nix/store/y33v0d88mjzvgkpznvd1i4zm4dq57lv6-latte-dock-0.8.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/y33v0d88mjzvgkpznvd1i4zm4dq57lv6-latte-dock-0.8.2
```

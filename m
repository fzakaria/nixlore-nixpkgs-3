From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-dock: 0.8.1 -> 0.8.2
Date: Fri, 09 Nov 2018 20:03:35 +0000
Message-ID: <50059.c437479230@nixpkgs.nixlore.dev>
In-Reply-To: <50059@nixpkgs.nixlore.dev>
References: <50059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50059#issuecomment-437479230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50059&attempt_id=0479a9a4-73b5-416e-8793-76f373734c97)

Attempted: latte-dock

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/8xjkyg3p44x4m30zbq439lvdjrzm379m-latte-dock-0.8.2
shrinking /nix/store/8xjkyg3p44x4m30zbq439lvdjrzm379m-latte-dock-0.8.2/lib/qt-5.11/plugins/plasma_containmentactions_lattecontextmenu.so
shrinking /nix/store/8xjkyg3p44x4m30zbq439lvdjrzm379m-latte-dock-0.8.2/lib/qt-5.11/qml/org/kde/latte/liblattedockplugin.so
shrinking /nix/store/8xjkyg3p44x4m30zbq439lvdjrzm379m-latte-dock-0.8.2/bin/latte-dock
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8xjkyg3p44x4m30zbq439lvdjrzm379m-latte-dock-0.8.2/lib  /nix/store/8xjkyg3p44x4m30zbq439lvdjrzm379m-latte-dock-0.8.2/bin
patching script interpreter paths in /nix/store/8xjkyg3p44x4m30zbq439lvdjrzm379m-latte-dock-0.8.2
checking for references to /build in /nix/store/8xjkyg3p44x4m30zbq439lvdjrzm379m-latte-dock-0.8.2...
postPatchMkspecs
postPatchMkspecs
```

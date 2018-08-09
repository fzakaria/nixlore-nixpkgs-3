From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update: latte-dock 0.7.5 -> 0.8.0
Date: Thu, 09 Aug 2018 05:46:11 +0000
Message-ID: <44644.c411643918@nixpkgs.nixlore.dev>
In-Reply-To: <44644@nixpkgs.nixlore.dev>
References: <44644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44644#issuecomment-411643918
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44644&attempt_id=baaf438d-4019-4166-bad9-56f026063234)

Attempted: latte-dock

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/sg2qdapzxs6ad1avl4y0jza0xyakcz7b-latte-dock-0.8.0
shrinking /nix/store/sg2qdapzxs6ad1avl4y0jza0xyakcz7b-latte-dock-0.8.0/bin/latte-dock
shrinking /nix/store/sg2qdapzxs6ad1avl4y0jza0xyakcz7b-latte-dock-0.8.0/lib/qt-5.11/plugins/plasma_containmentactions_lattecontextmenu.so
shrinking /nix/store/sg2qdapzxs6ad1avl4y0jza0xyakcz7b-latte-dock-0.8.0/lib/qt-5.11/qml/org/kde/latte/liblattedockplugin.so
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sg2qdapzxs6ad1avl4y0jza0xyakcz7b-latte-dock-0.8.0/lib  /nix/store/sg2qdapzxs6ad1avl4y0jza0xyakcz7b-latte-dock-0.8.0/bin 
patching script interpreter paths in /nix/store/sg2qdapzxs6ad1avl4y0jza0xyakcz7b-latte-dock-0.8.0
checking for references to /tmp/nix-build-latte-dock-0.8.0.drv-0 in /nix/store/sg2qdapzxs6ad1avl4y0jza0xyakcz7b-latte-dock-0.8.0...
postPatchMkspecs
postPatchMkspecs
```

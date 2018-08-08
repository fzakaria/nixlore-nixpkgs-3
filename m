From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remmina: 1.2.30.1 -> 1.2.31.2
Date: Wed, 08 Aug 2018 09:31:53 +0000
Message-ID: <44694.c411346076@nixpkgs.nixlore.dev>
In-Reply-To: <44694@nixpkgs.nixlore.dev>
References: <44694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44694#issuecomment-411346076
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44694&attempt_id=4e7c1c09-f316-4b70-ba7d-70c8e7aca3b8)

Attempted: remmina

Partial log (click to expand)
```
shrinking /nix/store/yhlk62i0ilcymv4w3n4yf9jb75wz9aja-libnice-0.1.14/bin/stund
shrinking /nix/store/yhlk62i0ilcymv4w3n4yf9jb75wz9aja-libnice-0.1.14/bin/stunbdc
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yhlk62i0ilcymv4w3n4yf9jb75wz9aja-libnice-0.1.14/lib  /nix/store/yhlk62i0ilcymv4w3n4yf9jb75wz9aja-libnice-0.1.14/bin
patching script interpreter paths in /nix/store/yhlk62i0ilcymv4w3n4yf9jb75wz9aja-libnice-0.1.14
checking for references to /build in /nix/store/yhlk62i0ilcymv4w3n4yf9jb75wz9aja-libnice-0.1.14...
cannot build derivation '/nix/store/y54vxm03q84kjpxpk2k0mc6ch6dv5ih7-gst-plugins-bad-1.14.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mcmp1crngycvg9z0452hmp5g1p66hyr7-webkitgtk-2.20.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/94mvcdz59qp9vbdlhgr9hw6cggpkania-remmina-1.2.31.2.drv': 4 dependencies couldn't be built
error: build of '/nix/store/94mvcdz59qp9vbdlhgr9hw6cggpkania-remmina-1.2.31.2.drv' failed
```

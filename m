From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: fix build w/ncurses, which is ncursesw
Date: Thu, 09 Aug 2018 19:20:54 +0000
Message-ID: <44719.c411867859@nixpkgs.nixlore.dev>
In-Reply-To: <44719@nixpkgs.nixlore.dev>
References: <44719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44719#issuecomment-411867859
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44719&attempt_id=a6ed0487-ca14-42f3-8c40-72d64dd74d88)

Attempted: utillinux

Partial log (click to expand)
```
cannot build derivation '/nix/store/i7dmgay7d10bjf1c7jg2gdw43qhd1c5h-meson-0.46.1.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/i8dw8b8k9zy5jng6vfvifkjl62d9jy9a-python3.6-lxml-4.2.3.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/9w787h1s126yba33055cmnznk60ffz4h-gnome-doc-utils-0.20.10.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/acp2wny5i5yccqhjz8mbc73d7pyf1g43-python3-3.6.6-env.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/5ypz7iy2dvk2vlpx1mkqfjaw0gzggbvx-shadow-4.6.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/wnzxd2dvvr546z0c4vzam10387n7crfm-util-linux-2.32.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/m2g1lygrxnm0vwm0x11p7wlf1y0b208p-glib-2.56.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/1khgfhzh7vghbqgpxcxrb12ajkn9g5rm-systemd-239.drv': 42 dependencies couldn't be built
cannot build derivation '/nix/store/n2715r26bi8nr2f32khd1a772y6j83yd-util-linux-2.32.1.drv': 8 dependencies couldn't be built
error: build of '/nix/store/n2715r26bi8nr2f32khd1a772y6j83yd-util-linux-2.32.1.drv' failed
```

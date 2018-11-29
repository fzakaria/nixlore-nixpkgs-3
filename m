From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: cross-fixes
Date: Thu, 29 Nov 2018 04:29:32 +0000
Message-ID: <51180.c442702568@nixpkgs.nixlore.dev>
In-Reply-To: <51180@nixpkgs.nixlore.dev>
References: <51180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51180#issuecomment-442702568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51180&attempt_id=0615853a-48d6-4add-8840-ac8e9ac4474b)

Attempted: luaPackages.luasocket, xorg.libX11, xorg.libXv

Partial log (click to expand)
```
cannot build derivation '/nix/store/qym2i90pv3cilb41z0w6hzz6xn2kfyfq-configd-osx-10.8.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/ffwgnx8qxa3jd44arm0kmb0avpc1d82f-python-2.7.15.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/8lic1cab790dkpbyjvn3p0j8jndysrnr-libxml2-2.9.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/42ijrrsx1qlhx04y27xa55b02hkikzqr-xcb-proto-1.13.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/0d0vi7r9pdr4qdzaaf2l5r5lk9j2aivh-libxslt-1.1.32.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/lllr4cliw3azgylw6sgkj2jf5pbvb560-libxcb-1.13.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/8q4lk09b4rsam0h3di050fjwr948pjh5-libX11-1.6.7.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/jc7bpgxi9hij72s1zlzqh13r4ngb5y1n-libXext-1.3.3.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/hr799mdrw4hbyfnsnaaxpf9izqcfb3k5-libXv-1.0.11.drv': 7 dependencies couldn't be built
error: build of '/nix/store/8q4lk09b4rsam0h3di050fjwr948pjh5-libX11-1.6.7.drv', '/nix/store/dm8xyzvl20lj20dsndz9rpzgg2k809av-lua5.2-socket-3.0-rc1.drv', '/nix/store/hr799mdrw4hbyfnsnaaxpf9izqcfb3k5-libXv-1.0.11.drv' failed
```

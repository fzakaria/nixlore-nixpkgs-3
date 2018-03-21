From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] libva: make `libva-full` the default
Date: Wed, 21 Mar 2018 02:01:36 +0000
Message-ID: <35115.c374815018@nixpkgs.nixlore.dev>
In-Reply-To: <35115@nixpkgs.nixlore.dev>
References: <35115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35115#issuecomment-374815018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35115&attempt_id=83bf64dd-af6c-46a6-a446-2f95e631b4a6)

Attempted: libva

Partial log (click to expand)
```
cannot build derivation '/nix/store/lrdf86c7vrdypjxmsda8ih2chx6qmxic-libXxf86vm-1.1.4.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/wh90qqrx80pr0n3y3n6a7j2q0269fgql-libvdpau-1.1.1.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/k3vrawbmaakcdcla8gq2jr7iacg20vrb-libXt-1.1.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/8hn6p7irm9pgn8mjswsklxlddzx41gl9-libXvMC-1.0.10.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/kdnf1sjyx27klnjgxz4lh3amxz3qr2ix-libarchive-3.3.2.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/mzx994bv038h7pns60js15i1ifg4vczb-cmake-3.10.2.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/rpnz45in5lkdjp5r2glvllx9b0b203ip-llvm-5.0.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/rxvw8saysxb7i8ql0azmfj2w98zyfjdb-mesa-noglu-17.3.6.drv': 33 dependencies couldn't be built
cannot build derivation '/nix/store/ryy3l65z0xmb50zxx6vxk3xdsf817rid-libva-full-2.1.0.drv': 12 dependencies couldn't be built
error: build of '/nix/store/ryy3l65z0xmb50zxx6vxk3xdsf817rid-libva-full-2.1.0.drv' failed
```

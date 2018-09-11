From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patch-shebangs: respect cross compilation for 18.09
Date: Tue, 11 Sep 2018 22:19:08 +0000
Message-ID: <46108.c420445332@nixpkgs.nixlore.dev>
In-Reply-To: <46108@nixpkgs.nixlore.dev>
References: <46108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46108#issuecomment-420445332
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46108&attempt_id=ab3a3377-bff5-42e8-b36b-f0395ec771dd)

Attempted: dhcpcd, stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/fh5aqvgjnm7mkg8v8z1yg4a91z45whx5-libmicrohttpd-0.9.59.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/zi5j5xfi581j0rlqy749l2fz08cy3a4l-pciutils-3.6.2.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/y2rj7qn0msfrdk8x44pa9lwiqi9prbzn-python3-3.6.6-env.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/h9rf1wrlnplq213f5wp4kximj60ani0z-gnu-efi-3.0.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/8xp26zjfdmr2gzznplz98acgn7qmifmg-shadow-4.6.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/aj17hdy4p1z3bwgvjhj0gr6yfcfhydas-util-linux-2.32.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/7yl24ql79vvzh8m32ql9vb4j26xl3kzk-glib-2.56.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/jxakfrlwmazsjdipy6338shqzsql93f5-systemd-239.drv': 42 dependencies couldn't be built
cannot build derivation '/nix/store/m85rbxsyzfykjjn32byficigzw1mxbfy-dhcpcd-7.0.8.drv': 4 dependencies couldn't be built
error: build of '/nix/store/kwgrkg6z99nq9j2flashhc9jl0gbk207-stdenv-linux.drv', '/nix/store/m85rbxsyzfykjjn32byficigzw1mxbfy-dhcpcd-7.0.8.drv' failed
```

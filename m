From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.15.0 -> 1.16.0
Date: Fri, 31 Aug 2018 00:29:05 +0000
Message-ID: <45795.c417510878@nixpkgs.nixlore.dev>
In-Reply-To: <45795@nixpkgs.nixlore.dev>
References: <45795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45795#issuecomment-417510878
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45795&attempt_id=2c0d7c99-d709-443b-9cbb-25e234ab6b45)

Attempted: sway, way-cooler

Partial log (click to expand)
```
cannot build derivation '/nix/store/kn8w7aym0cybiifym6mkf7225z7vpnmd-rust_wayland-client-0.9.10.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/1h0yvc8mwd5xkcibx1jagayyav32n2br-rust_wayland-client-0.9.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/np5b90764giy9w9sb2rnph6san79l8ph-rust_way-cooler-0.8.0.drv': 56 dependencies couldn't be built
cannot build derivation '/nix/store/jrfgrpizyym761fkclw2r21lfyilf2f1-rust_way-cooler-client-helpers-0.1.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/nk96n0h639x1fsjfi332sd1gjhxhh0yg-rust_way-cooler-client-helpers-0.1.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/vwq1z93kclxlp61vj0cb01wyxmsr3yf3-rust_wayland-kbd-0.9.0.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/v5i4fss72xijp2w3399p2csi9vrqk4nw-rust_wc-bg-0.3.0.drv': 49 dependencies couldn't be built
cannot build derivation '/nix/store/yk3qyvlj7l96932qix3p5fsr8bsamkfl-rust_wc-lock-0.2.1.drv': 57 dependencies couldn't be built
cannot build derivation '/nix/store/y6kzf67n85qzy7v8q82zgg04l72sp82i-way-cooler-with-extensions-0.8.0.drv': 4 dependencies couldn't be built
error: build of '/nix/store/y6kzf67n85qzy7v8q82zgg04l72sp82i-way-cooler-with-extensions-0.8.0.drv' failed
```

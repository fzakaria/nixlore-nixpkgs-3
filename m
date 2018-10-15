From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf3: support cross compilation
Date: Mon, 15 Oct 2018 12:20:01 +0000
Message-ID: <48450.c429831027@nixpkgs.nixlore.dev>
In-Reply-To: <48450@nixpkgs.nixlore.dev>
References: <48450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48450#issuecomment-429831027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48450&attempt_id=d706aa36-8afd-4f27-8ee6-689a0c41b1ed)

Attempted: pkgsCross.aarch64-multiplatform.protobuf3_6

Partial log (click to expand)
```
builder for '/nix/store/ryphibmpkybq5jiixwsbp7gis1w0qkpp-linux-headers-4.18.3-aarch64-unknown-linux-gnu.drv' failed with exit code 2
cannot build derivation '/nix/store/ga9fig6p18j8k3d5cpc4x0lpk1mgidcs-glibc-2.27-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0jzfhiaiajkg68blk38l9xk55snwf690-aarch64-unknown-linux-gnu-binutils-wrapper-2.30.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2adj4rjbmc124094ybj8w733r64zqwf9-aarch64-unknown-linux-gnu-stage-final-gcc-debug-7.3.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qgivv901jhnpaa8xczfpbaq0pwr7mw0p-aarch64-unknown-linux-gnu-stage-final-gcc-debug-wrapper-7.3.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/bfb5h7di349m96lg1h2vpmnixjf8mdmb-stdenv-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wdy5jprnz782pdlj0c400vm514wiybv3-zlib-1.2.11-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2mbk25bgpn88v7rip0vhppj7lc7vg0n2-protobuf-3.6.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/41mldzd050s1g2avghn9y1x9liwip1rl-protobuf-3.6.1-aarch64-unknown-linux-gnu.drv': 3 dependencies couldn't be built
error: build of '/nix/store/41mldzd050s1g2avghn9y1x9liwip1rl-protobuf-3.6.1-aarch64-unknown-linux-gnu.drv' failed
```

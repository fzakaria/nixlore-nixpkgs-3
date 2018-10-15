From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf3: support cross compilation
Date: Mon, 15 Oct 2018 09:09:34 +0000
Message-ID: <48450.c429766572@nixpkgs.nixlore.dev>
In-Reply-To: <48450@nixpkgs.nixlore.dev>
References: <48450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48450#issuecomment-429766572
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48450&attempt_id=a2498aca-f219-4a4f-9d3b-987892693b6e)

Attempted: pkgsCross.aarch64-multiplatform.protobuf3_6

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/cqaicin88gfpxj3s9hrzzpax8qfihgjh-aarch64-unknown-linux-gnu-stage-static-gcc-debug-wrapper-7.3.0
building '/nix/store/h01gfa1ihlcclrhw925cvjm12rp884i3-stdenv-darwin.drv'...
cannot build derivation '/nix/store/ga9fig6p18j8k3d5cpc4x0lpk1mgidcs-glibc-2.27-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0jzfhiaiajkg68blk38l9xk55snwf690-aarch64-unknown-linux-gnu-binutils-wrapper-2.30.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2adj4rjbmc124094ybj8w733r64zqwf9-aarch64-unknown-linux-gnu-stage-final-gcc-debug-7.3.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qgivv901jhnpaa8xczfpbaq0pwr7mw0p-aarch64-unknown-linux-gnu-stage-final-gcc-debug-wrapper-7.3.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/bfb5h7di349m96lg1h2vpmnixjf8mdmb-stdenv-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wdy5jprnz782pdlj0c400vm514wiybv3-zlib-1.2.11-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ymcwwwzfg60sbjfykiifckg005bgbxp8-protobuf-3.6.1-aarch64-unknown-linux-gnu.drv': 2 dependencies couldn't be built
error: build of '/nix/store/ymcwwwzfg60sbjfykiifckg005bgbxp8-protobuf-3.6.1-aarch64-unknown-linux-gnu.drv' failed
```

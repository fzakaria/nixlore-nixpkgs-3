From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] autoPatchelfHook: Fixes/improvements for Android SDK emulator
Date: Mon, 26 Nov 2018 02:30:24 +0000
Message-ID: <50802.c441501120@nixpkgs.nixlore.dev>
In-Reply-To: <50802@nixpkgs.nixlore.dev>
References: <50802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50802#issuecomment-441501120
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50802&attempt_id=795b465e-13a1-4ae8-a806-89f7765e059d)

Attempted: autoPatchelfHook

Partial log (click to expand)
```
[ 68%] Updating PPCGenFastISel.inc...
building of '/nix/store/plp1iag0842vjjzlzv7ynn6xahrapvx1-llvm-5.0.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/hv8vrp6shlb2lnmg8s9jfgdq56gp61pq-cctools-port-895.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dwz8z4clzb5f37arljbhd34ifmn9010z-clang-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gakqwwlvhgnb6y7xp5qxvrjczz7ql4yy-compiler-rt-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y01mnj37vk51my6yxyjdrzgv2wb00sfx-cctools-binutils-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gjgmbdh04sfv3kmhdlajm23vsgm0six7-cctools-binutils-darwin-wrapper.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q6iw6cww7baxq43zmwkxj491k8a07s3l-stdenv-darwin.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/0i897mrh9syp4k2qjh2mimnzvbjzk340-auto-patchelf-hook.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0i897mrh9syp4k2qjh2mimnzvbjzk340-auto-patchelf-hook.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make isELF more precise
Date: Sun, 23 Sep 2018 23:00:07 +0000
Message-ID: <47249.c423854464@nixpkgs.nixlore.dev>
In-Reply-To: <47249@nixpkgs.nixlore.dev>
References: <47249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47249#issuecomment-423854464
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47249&attempt_id=d516aa06-df99-425d-9336-2985ace96df5)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/k1qg9fjxj6w9xkkjndmbj5n297995ard-help2man-1.47.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jip8r8fpbhcwbr6bzq50dmh10pg1k88r-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/y163ixn03ivk39g5fdfpsl64ynmc3vwm-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/mizr0k2y0z3djn9bxij1cmjba6qkz7j6-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vfh9vzpz9kllskzb553iplinmgzd5gmv-libtool-2.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ni7xdz4j0k9aml0rxchzyacby0rsblad-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/i6xpqpix8vxqkqwmq8v2rg0ivrpc0slf-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/vqcyrixjs4pl7965sarsmrsr9pg19aiy-patch-2.7.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/r6in5v8xkzywr4pd542fmvvvsph52n8n-stdenv-linux.drv': 25 dependencies couldn't be built
error: build of '/nix/store/r6in5v8xkzywr4pd542fmvvvsph52n8n-stdenv-linux.drv' failed
```

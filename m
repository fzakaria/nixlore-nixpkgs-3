From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "emulator" function to systems
Date: Fri, 30 Nov 2018 01:06:06 +0000
Message-ID: <50212.c443052805@nixpkgs.nixlore.dev>
In-Reply-To: <50212@nixpkgs.nixlore.dev>
References: <50212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50212#issuecomment-443052805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50212&attempt_id=ea8d1f51-9749-45e6-b003-697ad65e4a64)

Attempted: pkgs.tests.cross.hello.aarch64-multiplatform

Partial log (click to expand)
```
cannot build derivation '/nix/store/pxsv55dmnybiw3vlj09xm9wqp1sjvzaa-aarch64-unknown-linux-gnu-stage-static-gcc-debug-wrapper-7.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2xxlwhl4xbrhap9vcbznqb0dc499amgd-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ivsl8nn7wchlk18mdlvpvi4x4h4l9z2z-glibc-2.27-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/27q3wv9ickn1jzwl56hhs5qzymc0bimh-aarch64-unknown-linux-gnu-binutils-wrapper-2.30.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mfii6k3b9gkzx3di873igc4zv25lm486-aarch64-unknown-linux-gnu-stage-final-gcc-debug-7.3.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/y1pmi8r81h54c1ywwwzvynrg4i29lw94-aarch64-unknown-linux-gnu-stage-final-gcc-debug-wrapper-7.3.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/slr4vxyf1lx8gvi4gykl9n6lwpzqlg5v-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/idwl0np1x4bqy78hf0rygfx258dx7wik-hello-2.10-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/16qfbkdq7dnlfk2713nscwnckkp07p6i-test-hello-2.10-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
error: build of '/nix/store/16qfbkdq7dnlfk2713nscwnckkp07p6i-test-hello-2.10-aarch64-unknown-linux-gnu.drv' failed
```

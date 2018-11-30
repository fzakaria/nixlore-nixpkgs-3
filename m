From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix breaking changes to make-derivation
Date: Fri, 30 Nov 2018 01:45:58 +0000
Message-ID: <51183.c443060748@nixpkgs.nixlore.dev>
In-Reply-To: <51183@nixpkgs.nixlore.dev>
References: <51183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51183#issuecomment-443060748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51183&attempt_id=d855048d-4d89-456e-823a-1c6e5d673ab2)

Attempted: stdenv, hello, pkgsCross.aarch64-multiplatform.hello

Partial log (click to expand)
```
cannot build derivation '/nix/store/lw8bzgpc3l6cl1gpb4gxwibwc34kk8cf-aarch64-unknown-linux-gnu-stage-static-gcc-debug-7.3.0.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/hpzrkr428mbgq66qflv3q545l5jp2nfn-aarch64-unknown-linux-gnu-stage-static-gcc-debug-wrapper-7.3.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/pnlr81awm2wn51r7wz6fr6ggppww3gxk-stdenv-linux.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/18s6hyk5ss8x7jnq1nia7qvdn5sywc8b-glibc-2.27-aarch64-unknown-linux-gnu.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/c40x2pm68m3q16ia21i62fzqnj5lrwxc-aarch64-unknown-linux-gnu-binutils-wrapper-2.30.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/6j05c47xqg2dd1wshqqqwqmpz2a9kf44-aarch64-unknown-linux-gnu-stage-final-gcc-debug-7.3.0.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/7mbkxa3dgsqjz4x6nmk1wj05r1zib8kl-aarch64-unknown-linux-gnu-stage-final-gcc-debug-wrapper-7.3.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/6k9rxgwyva1c5j9w56dw0c3fl1lly3pi-stdenv-linux.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/cj07wpi5zckdhyzx89fafqb51zv7hjad-hello-2.10-aarch64-unknown-linux-gnu.drv': 2 dependencies couldn't be built
error: build of '/nix/store/75cma6l5wsppbqfxzg7c6rxw3ygah28b-hello-2.10.drv', '/nix/store/cj07wpi5zckdhyzx89fafqb51zv7hjad-hello-2.10-aarch64-unknown-linux-gnu.drv', '/nix/store/g4g3mxly9v75xnici5xid1i45044xj33-stdenv-linux.drv' failed
```

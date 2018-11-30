From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix breaking changes to make-derivation
Date: Fri, 30 Nov 2018 01:47:45 +0000
Message-ID: <51183.c443061074@nixpkgs.nixlore.dev>
In-Reply-To: <51183@nixpkgs.nixlore.dev>
References: <51183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51183#issuecomment-443061074
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51183&attempt_id=d0c97030-2372-4504-82c1-2aa8c353c494)

Attempted: stdenv, hello, pkgsCross.aarch64-multiplatform.hello

Partial log (click to expand)
```
cannot build derivation '/nix/store/743m2cl1hb56npvbz35pi3zpf4601y22-aarch64-unknown-linux-gnu-stage-static-gcc-debug-7.3.0.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/3ydm1bw7vpgid1adf6syxs8ii29pzlqh-aarch64-unknown-linux-gnu-stage-static-gcc-debug-wrapper-7.3.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/7ync4k4j2msdbzmvycsar1nqbgczk1fh-stdenv-darwin.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/095xkpjm2mqcilfm3k06879l6hiwnl1a-glibc-2.27-aarch64-unknown-linux-gnu.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/6w5zhibcyg3k9mnki336qdbaq9hqc6wc-aarch64-unknown-linux-gnu-binutils-wrapper-2.30.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/g1nh8gbcx2qimrmpz60id4lxgpza6ms2-aarch64-unknown-linux-gnu-stage-final-gcc-debug-7.3.0.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/4rfi8s0qsxxkrxpvk737nyn12pbflw2r-aarch64-unknown-linux-gnu-stage-final-gcc-debug-wrapper-7.3.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/34y3w4zp8yi8pxncsf936sdrrk9hp6ka-stdenv-darwin.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/v42aygdsiray7yl2kj3lbjld0bk4f7jw-hello-2.10-aarch64-unknown-linux-gnu.drv': 2 dependencies couldn't be built
error: build of '/nix/store/134bg2x6pwf3yx7g2l0s8mkc1ghwqcsb-hello-2.10.drv', '/nix/store/17jilrg4arc0xhgni6012bypgi1a0bpy-stdenv-darwin.drv', '/nix/store/v42aygdsiray7yl2kj3lbjld0bk4f7jw-hello-2.10-aarch64-unknown-linux-gnu.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: mass rebuild noop cleanups
Date: Sun, 23 Sep 2018 22:40:23 +0000
Message-ID: <47233.c423853454@nixpkgs.nixlore.dev>
In-Reply-To: <47233@nixpkgs.nixlore.dev>
References: <47233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47233#issuecomment-423853454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47233&attempt_id=80a970be-189e-4a31-9700-68eda9dea4db)

Attempted: gcc7, libdaemon, linuxHeaders, llvm_5, newt, pkgconfig, stdenv, texinfo

Partial log (click to expand)
```
cannot build derivation '/nix/store/n9h95acfhrbcwzdqhwfdmz4k0w47kaq0-python2.7-setuptools-40.2.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/5xa4a9yhl1vjz6z3yd3s3qvqy0l873xn-intltool-0.51.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/6fwnk4aafk22blx32zidhrdanza1hp83-gnome-doc-utils-0.20.10.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/zqrrwj8aj7imqhvx0za4p5jpgmwwaqn2-shadow-4.6.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/3q1gfdsb4m4xij9fl2pqd8kgaix0jffb-util-linux-2.32.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/2zwfqf7wxrdzfqrci2hfgs5fhh4grm8f-e2fsprogs-1.44.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/hp5q28yfb2qm7rx6lkbi2qgb8c6m5zb1-libarchive-3.3.2.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/wm190qsyxr4x67nz03ax13g2wm5szy8g-cmake-3.12.1.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/6xc0rfc7zrd54zdm1v2c7sgmr63q9p29-llvm-5.0.2.drv': 8 dependencies couldn't be built
error: build of '/nix/store/0ggn1lksci3bqafxci1i2piav2hb9kgc-libdaemon-0.14.drv', '/nix/store/19r3ybk964qvn9z9v0fbjrdync1zhkwy-pkg-config-0.29.2.drv', '/nix/store/24l0dgjqa05h0rzyr8v3vzz5kwn4qi31-texinfo-6.5.drv', '/nix/store/6xc0rfc7zrd54zdm1v2c7sgmr63q9p29-llvm-5.0.2.drv', '/nix/store/d3l5p3nw39bfx6mw39lpj5vcm7apjnk9-stdenv-linux.drv', '/nix/store/pd779klp2ccm4jwq58f4fjb42rsc3qsd-gcc-wrapper-7.3.0.drv', '/nix/store/rw3khxaz9aq23mz4wk6qgwdxw9gh0qlv-newt-0.52.20.drv', '/nix/store/zf18v6yw0k07zhz9ddjv7j7qgf0458d2-linux-headers-4.18.3.drv' failed
```

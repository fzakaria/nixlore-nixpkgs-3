From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] lib: Fix #30902 on 18.03
Date: Sat, 24 Mar 2018 00:33:29 +0000
Message-ID: <37337.c375832038@nixpkgs.nixlore.dev>
In-Reply-To: <37337@nixpkgs.nixlore.dev>
References: <37337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37337#issuecomment-375832038
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37337&attempt_id=5877651f-0c46-4079-bffb-f07fae502612)

Attempted: ceph, dvdisaster, libatomic_ops, nethack, pond, stdenv

The following builds were skipped because they don't evaluate on aarch64-linux: pharo, robo3t

Partial log (click to expand)
```
   Compiling backtrace v0.3.4
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_const_math)
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.24.0-src/src/libproc_macro)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_ext)
building of '/nix/store/5yigr43p3jm8vafrdn36gzhlkf1gn2l2-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/scl65cigwb900awwbg3sm34vdwldzcr3-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s1b9jd53gvc7l9vlrkrpwafapj2xdh7i-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/n03h18pkl4x1rsjr7sh96arwbaiyglkx-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p31i978kjiwlzpybykh6m2pfds9v2c8a-pond-20150830-bce6e0d.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/p31i978kjiwlzpybykh6m2pfds9v2c8a-pond-20150830-bce6e0d.drv', '/nix/store/x3hygd84c9fcdv2vxm1956yh4ia45vg2-ceph-12.2.2.drv' failed
```

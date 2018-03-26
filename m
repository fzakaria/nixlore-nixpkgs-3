From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.32.1 -> 0.35.0
Date: Mon, 26 Mar 2018 00:34:24 +0000
Message-ID: <37811.c376016817@nixpkgs.nixlore.dev>
In-Reply-To: <37811@nixpkgs.nixlore.dev>
References: <37811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37811#issuecomment-376016817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37811&attempt_id=6ed7b67e-6162-4093-b588-07e4c3223de5)

Attempted: rust-bindgen

Partial log (click to expand)
```
cannot build derivation '/nix/store/1pn2clhi3i8sq1q368facc95hh4svxyy-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/08slws8vilqcmxl6fbnz517vc2rjxsy3-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/3fzzzsfisg2h86rxs2avj2fyf752zn8b-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/p6b7f7yi62bs2b1fbl9l57a0x4k1nycb-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/1qal8y5zj5iaivi1aqrn9zkvfyxnibvx-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/5avkfqyb5282njn9ynk7dng49ac11vr7-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/2yzqibns6x0xviwgyrwvfr1nz8i4ywqf-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/z7012mivjrikncyf3hvwa8xhn3vd5yx0-rust-bindgen-0.35.0-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/61g5g0yikys71wry369hbj6w79dfqsfr-rust-bindgen-0.35.0.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/61g5g0yikys71wry369hbj6w79dfqsfr-rust-bindgen-0.35.0.drv' failed
```

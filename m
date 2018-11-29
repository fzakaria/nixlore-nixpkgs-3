From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 1.13.0 -> 1.15.0
Date: Thu, 29 Nov 2018 17:47:36 +0000
Message-ID: <51136.c442928107@nixpkgs.nixlore.dev>
In-Reply-To: <51136@nixpkgs.nixlore.dev>
References: <51136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51136#issuecomment-442928107
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51136&attempt_id=115acd67-cbf2-4cad-8229-764687436016)

Attempted: rustup

Partial log (click to expand)
```
cannot build derivation '/nix/store/nz7fn4g0v0db5xjzp7ryayg9215x539v-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/a33rpn03rn4swqc4fdy0m4i2a4dkpj26-rust_crates-io-0.11.0.drv': 27 dependencies couldn't be built
cannot build derivation '/nix/store/xskq2n07y1x0v23sr2phxyyajrbydqcv-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/mknzd54mw5g60b7ijcp12xkk43l2n88v-rust_git2-curl-0.7.0.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/wm7diyrvpark469zsk76cbkgf1pwhcmq-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/82c43nly6rw7sdy7b3y8dvvhnihsdw9b-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/iygsx3cg9mh95xg5g6167jmhxf4rz795-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/mjg846wdbba842cv64r4r4jaj0g6gj3r-rustup-1.15.0-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/x3dc3c3qad20pzkf65ivnffmr9yybm8d-rustup-1.15.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/x3dc3c3qad20pzkf65ivnffmr9yybm8d-rustup-1.15.0.drv' failed
```

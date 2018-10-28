From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixdoc: init at 1.0.1
Date: Sun, 28 Oct 2018 20:51:18 +0000
Message-ID: <49358.c433740323@nixpkgs.nixlore.dev>
In-Reply-To: <49358@nixpkgs.nixlore.dev>
References: <49358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49358#issuecomment-433740323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49358&attempt_id=53bb5518-7dd4-4dd4-9b8d-2addb56c8995)

Attempted: nixdoc

Partial log (click to expand)
```
error: aborting due to previous error

builder for '/nix/store/1s0kswy9caa8fllj6gpbdb2pgsr4da39-rust_serde_derive-1.0.18.drv' failed with exit code 1
cannot build derivation '/nix/store/y9bx530ci0xzs7744xazah5v0a4h01kl-rust_crates-io-0.11.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/255bl7fhn0i1dgw50c3grv16nv21yx17-rust_docopt-0.8.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r7bq8w0hfsw9z8bp5h9wiiqpzs0ncly8-rust_cargo-0.22.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/by2d4v9rzz0isiipf6qblc5v0175dmyn-rust_cargo-vendor-0.1.13.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/452hqa6zn1wd0affy88bzzr6xhc3qs8h-nixdoc-1.0.1-vendor.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lwajv14mr7sxid6sp83nnsdmvzyc8wz0-nixdoc-1.0.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/lwajv14mr7sxid6sp83nnsdmvzyc8wz0-nixdoc-1.0.1.drv' failed
```

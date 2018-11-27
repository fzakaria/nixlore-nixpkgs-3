From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 1.13.0 -> 1.15.0
Date: Tue, 27 Nov 2018 20:14:11 +0000
Message-ID: <51136.c442201118@nixpkgs.nixlore.dev>
In-Reply-To: <51136@nixpkgs.nixlore.dev>
References: <51136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51136#issuecomment-442201118
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51136&attempt_id=0f7d2d36-bdd5-481e-92b1-58bf9c9b5d9c)

Attempted: rustup

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6lhchnbgaadlh7hqq6sw7dlri6h2kxgs-rust_cargo-vendor-0.1.13
shrinking /nix/store/6lhchnbgaadlh7hqq6sw7dlri6h2kxgs-rust_cargo-vendor-0.1.13/bin/cargo-vendor
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6lhchnbgaadlh7hqq6sw7dlri6h2kxgs-rust_cargo-vendor-0.1.13/lib  /nix/store/6lhchnbgaadlh7hqq6sw7dlri6h2kxgs-rust_cargo-vendor-0.1.13/bin
patching script interpreter paths in /nix/store/6lhchnbgaadlh7hqq6sw7dlri6h2kxgs-rust_cargo-vendor-0.1.13
checking for references to /build in /nix/store/6lhchnbgaadlh7hqq6sw7dlri6h2kxgs-rust_cargo-vendor-0.1.13...
cannot build derivation '/nix/store/1fcsyngzimzl0bnrllkxl6p6dlcp2rch-rustup-1.15.0-vendor.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0s34b6b3s8sfxlpyk4703md4ff8jk9vy-rustup-1.15.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/0s34b6b3s8sfxlpyk4703md4ff8jk9vy-rustup-1.15.0.drv' failed
```

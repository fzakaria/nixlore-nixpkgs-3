From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-vendor: fix build
Date: Sun, 20 May 2018 10:39:36 +0000
Message-ID: <40808.c390471958@nixpkgs.nixlore.dev>
In-Reply-To: <40808@nixpkgs.nixlore.dev>
References: <40808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40808#issuecomment-390471958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40808&attempt_id=cae0b16d-d700-4eee-8925-8c4dbc7c64e1)

Attempted: cargo-vendor

Partial log (click to expand)
```
warning: redundant linker flag specified for library `ssl`

warning: redundant linker flag specified for library `z`

installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/74f9c2j0h9j65fsa1qgf0z3nv0i87dp2-rust_cargo-vendor-0.1.13/lib  /nix/store/74f9c2j0h9j65fsa1qgf0z3nv0i87dp2-rust_cargo-vendor-0.1.13/bin
patching script interpreter paths in /nix/store/74f9c2j0h9j65fsa1qgf0z3nv0i87dp2-rust_cargo-vendor-0.1.13
/nix/store/74f9c2j0h9j65fsa1qgf0z3nv0i87dp2-rust_cargo-vendor-0.1.13
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] defaultCrateOverrides: add serde_derive
Date: Sun, 28 Oct 2018 22:02:12 +0000
Message-ID: <49373.c433745587@nixpkgs.nixlore.dev>
In-Reply-To: <49373@nixpkgs.nixlore.dev>
References: <49373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49373#issuecomment-433745587
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49373&attempt_id=abc88267-c69a-43a1-854f-3ab456dead1d)

Attempted: cargo-vendor

Partial log (click to expand)
```
warning: redundant linker flag specified for library `ssl`

warning: redundant linker flag specified for library `z`

installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yz7si2djix3rw3skfb7bikf1fa3nn206-rust_cargo-vendor-0.1.13/lib  /nix/store/yz7si2djix3rw3skfb7bikf1fa3nn206-rust_cargo-vendor-0.1.13/bin
patching script interpreter paths in /nix/store/yz7si2djix3rw3skfb7bikf1fa3nn206-rust_cargo-vendor-0.1.13
/nix/store/yz7si2djix3rw3skfb7bikf1fa3nn206-rust_cargo-vendor-0.1.13
```

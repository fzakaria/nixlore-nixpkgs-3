From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 0.8.0 -> 0.10.0
Date: Sun, 28 Oct 2018 10:53:05 +0000
Message-ID: <49331.c433694457@nixpkgs.nixlore.dev>
In-Reply-To: <49331@nixpkgs.nixlore.dev>
References: <49331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49331#issuecomment-433694457
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49331&attempt_id=cd6450c6-0319-46d8-b5c8-117dd5ffdd64)

Attempted: pijul

Partial log (click to expand)
```
ls: cannot access 'target/bin': No such file or directory
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bb0v8454qpa0xz8gxpigahh0ra2vccxf-rust_ignore-0.2.2/lib
patching script interpreter paths in /nix/store/bb0v8454qpa0xz8gxpigahh0ra2vccxf-rust_ignore-0.2.2
cannot build derivation '/nix/store/r7bq8w0hfsw9z8bp5h9wiiqpzs0ncly8-rust_cargo-0.22.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/by2d4v9rzz0isiipf6qblc5v0175dmyn-rust_cargo-vendor-0.1.13.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/whc5gjmb86qiisswx1yaamnnvgvjidbn-pijul-0.10.0-vendor.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jp0bl5j0li6cvi3vl573sm5qlw9xmsya-pijul-0.10.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jp0bl5j0li6cvi3vl573sm5qlw9xmsya-pijul-0.10.0.drv' failed
```

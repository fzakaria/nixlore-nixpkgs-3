From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 0.8.0 -> 0.8.3
Date: Thu, 22 Feb 2018 11:05:44 +0000
Message-ID: <35225.c367647387@nixpkgs.nixlore.dev>
In-Reply-To: <35225@nixpkgs.nixlore.dev>
References: <35225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35225#issuecomment-367647387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35225&attempt_id=9e6a00a5-6b7e-4e69-b816-736d3f874b0c)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cyksc1wgpc6n6zz8j1mqly31zhzi2hbc-rust_cargo-vendor-0.1.13
shrinking /nix/store/cyksc1wgpc6n6zz8j1mqly31zhzi2hbc-rust_cargo-vendor-0.1.13/bin/cargo-vendor
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cyksc1wgpc6n6zz8j1mqly31zhzi2hbc-rust_cargo-vendor-0.1.13/lib  /nix/store/cyksc1wgpc6n6zz8j1mqly31zhzi2hbc-rust_cargo-vendor-0.1.13/bin
patching script interpreter paths in /nix/store/cyksc1wgpc6n6zz8j1mqly31zhzi2hbc-rust_cargo-vendor-0.1.13
checking for references to /build in /nix/store/cyksc1wgpc6n6zz8j1mqly31zhzi2hbc-rust_cargo-vendor-0.1.13...
cannot build derivation '/nix/store/qws2x2k2jnkgmjxza5fxajdaggy8y03a-pijul-0.8.3-vendor.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y8c2z64kcspw6lk3z940f2fkjsagzfg8-pijul-0.8.3.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/y8c2z64kcspw6lk3z940f2fkjsagzfg8-pijul-0.8.3.drv' failed
```

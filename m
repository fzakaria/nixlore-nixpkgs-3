From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carnix: 0.6.0 -> 0.6.5
Date: Sat, 03 Feb 2018 22:42:31 +0000
Message-ID: <34568.c362861444@nixpkgs.nixlore.dev>
In-Reply-To: <34568@nixpkgs.nixlore.dev>
References: <34568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34568#issuecomment-362861444
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34568&attempt_id=1934702d-1cdd-43ac-84e0-b21b61cc5546)

Partial log (click to expand)
```
warning: redundant linker flag specified for library `z`

/nix/store/pa9mggxfc2965vqf15nwjk58x687m0jl-stdenv-darwin/setup: line 1314: [: cargo_vendor: integer expression expected
installing
post-installation fixup
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lxlf0pc35hb7lv1z97rw2gxlfwr7vd8x-rust_cargo-vendor-0.1.13/lib  /nix/store/lxlf0pc35hb7lv1z97rw2gxlfwr7vd8x-rust_cargo-vendor-0.1.13/bin
patching script interpreter paths in /nix/store/lxlf0pc35hb7lv1z97rw2gxlfwr7vd8x-rust_cargo-vendor-0.1.13
/nix/store/ghs9bl8k78ma345pssi16x91vnmdha29-rust_carnix-0.6.5
/nix/store/lxlf0pc35hb7lv1z97rw2gxlfwr7vd8x-rust_cargo-vendor-0.1.13
```

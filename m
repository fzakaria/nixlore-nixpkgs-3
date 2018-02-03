From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carnix: 0.6.0 -> 0.6.5
Date: Sat, 03 Feb 2018 22:58:20 +0000
Message-ID: <34568.c362862652@nixpkgs.nixlore.dev>
In-Reply-To: <34568@nixpkgs.nixlore.dev>
References: <34568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34568#issuecomment-362862652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34568&attempt_id=f05a3c89-ccc4-4152-ab32-cb1c2f83e850)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dnl2blxc0h3mxcas06fqvqwagc5ivcg0-rust_cargo-vendor-0.1.13
shrinking /nix/store/dnl2blxc0h3mxcas06fqvqwagc5ivcg0-rust_cargo-vendor-0.1.13/bin/cargo-vendor
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dnl2blxc0h3mxcas06fqvqwagc5ivcg0-rust_cargo-vendor-0.1.13/lib  /nix/store/dnl2blxc0h3mxcas06fqvqwagc5ivcg0-rust_cargo-vendor-0.1.13/bin
patching script interpreter paths in /nix/store/dnl2blxc0h3mxcas06fqvqwagc5ivcg0-rust_cargo-vendor-0.1.13
checking for references to /build in /nix/store/dnl2blxc0h3mxcas06fqvqwagc5ivcg0-rust_cargo-vendor-0.1.13...
/nix/store/5ysv6iccjksfrv565vrmalffy7r2xcck-rust_carnix-0.6.5
/nix/store/dnl2blxc0h3mxcas06fqvqwagc5ivcg0-rust_cargo-vendor-0.1.13
```

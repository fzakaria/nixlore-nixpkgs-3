From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-asm: fix build on macOS Mojave
Date: Sat, 03 Nov 2018 09:00:21 +0000
Message-ID: <49673.c435572119@nixpkgs.nixlore.dev>
In-Reply-To: <49673@nixpkgs.nixlore.dev>
References: <49673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49673#issuecomment-435572119
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49673&attempt_id=a77cd9f2-7a5e-4839-ba0d-f7fa2675fa63)

Attempted: cargo-asm

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0pihpzlrh1wj4kgk5kb9i2fpz93i9ysr-cargo-asm-0.1.16
shrinking /nix/store/0pihpzlrh1wj4kgk5kb9i2fpz93i9ysr-cargo-asm-0.1.16/bin/cargo-asm
shrinking /nix/store/0pihpzlrh1wj4kgk5kb9i2fpz93i9ysr-cargo-asm-0.1.16/bin/cargo-llvm-ir
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0pihpzlrh1wj4kgk5kb9i2fpz93i9ysr-cargo-asm-0.1.16/bin
patching script interpreter paths in /nix/store/0pihpzlrh1wj4kgk5kb9i2fpz93i9ysr-cargo-asm-0.1.16
checking for references to /build in /nix/store/0pihpzlrh1wj4kgk5kb9i2fpz93i9ysr-cargo-asm-0.1.16...
/nix/store/0pihpzlrh1wj4kgk5kb9i2fpz93i9ysr-cargo-asm-0.1.16
```

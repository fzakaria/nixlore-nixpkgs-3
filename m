From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-asm: init at 0.1.16
Date: Wed, 01 Aug 2018 13:05:48 +0000
Message-ID: <44182.c409567715@nixpkgs.nixlore.dev>
In-Reply-To: <44182@nixpkgs.nixlore.dev>
References: <44182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44182#issuecomment-409567715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44182&attempt_id=356eb9d2-95eb-49ed-a217-0b756e0381bb)

Attempted: cargo-asm

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xcwlk91jgg1k3b1vi335awdzhh3375jh-cargo-asm-0.1.16
shrinking /nix/store/xcwlk91jgg1k3b1vi335awdzhh3375jh-cargo-asm-0.1.16/bin/cargo-llvm-ir
shrinking /nix/store/xcwlk91jgg1k3b1vi335awdzhh3375jh-cargo-asm-0.1.16/bin/cargo-asm
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xcwlk91jgg1k3b1vi335awdzhh3375jh-cargo-asm-0.1.16/bin
patching script interpreter paths in /nix/store/xcwlk91jgg1k3b1vi335awdzhh3375jh-cargo-asm-0.1.16
checking for references to /build in /nix/store/xcwlk91jgg1k3b1vi335awdzhh3375jh-cargo-asm-0.1.16...
/nix/store/xcwlk91jgg1k3b1vi335awdzhh3375jh-cargo-asm-0.1.16
```

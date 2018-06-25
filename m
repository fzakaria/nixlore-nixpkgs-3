From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fac: 1.1.0 -> 2.0.0
Date: Mon, 25 Jun 2018 14:45:22 +0000
Message-ID: <42566.c399977552@nixpkgs.nixlore.dev>
In-Reply-To: <42566@nixpkgs.nixlore.dev>
References: <42566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42566#issuecomment-399977552
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42566&attempt_id=b2d72712-5563-4e15-8553-2a6849bd36d5)

Attempted: fac

Partial log (click to expand)
```
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rsrzrczp6f5rfiyp0xcznjyhn7iyxwa5-fac-2.0.0-bin/bin
patching script interpreter paths in /nix/store/rsrzrczp6f5rfiyp0xcznjyhn7iyxwa5-fac-2.0.0-bin
checking for references to /build in /nix/store/rsrzrczp6f5rfiyp0xcznjyhn7iyxwa5-fac-2.0.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/si33jlad0ycsj31i0xql8xd7jkc0fd5x-fac-2.0.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/si33jlad0ycsj31i0xql8xd7jkc0fd5x-fac-2.0.0
/nix/store/si33jlad0ycsj31i0xql8xd7jkc0fd5x-fac-2.0.0/share/go/src/github.com/mkchoi212/fac/assets/doc/convert-to-man: interpreter directive changed from "/bin/sh -e" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/si33jlad0ycsj31i0xql8xd7jkc0fd5x-fac-2.0.0...
/nix/store/rsrzrczp6f5rfiyp0xcznjyhn7iyxwa5-fac-2.0.0-bin
```

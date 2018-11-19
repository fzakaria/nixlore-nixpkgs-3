From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nasm: 2.13.03 -> 2.14
Date: Mon, 19 Nov 2018 07:20:06 +0000
Message-ID: <50678.c439794302@nixpkgs.nixlore.dev>
In-Reply-To: <50678@nixpkgs.nixlore.dev>
References: <50678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50678#issuecomment-439794302
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50678&attempt_id=ae5464f1-b3af-4158-8a2e-f6b0f58d8af2)

Attempted: nasm

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9c3x2633icjgldz0kczw48l5f92gq7s0-nasm-2.14
shrinking /nix/store/9c3x2633icjgldz0kczw48l5f92gq7s0-nasm-2.14/bin/ndisasm
shrinking /nix/store/9c3x2633icjgldz0kczw48l5f92gq7s0-nasm-2.14/bin/nasm
gzipping man pages under /nix/store/9c3x2633icjgldz0kczw48l5f92gq7s0-nasm-2.14/share/man/
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9c3x2633icjgldz0kczw48l5f92gq7s0-nasm-2.14/bin
patching script interpreter paths in /nix/store/9c3x2633icjgldz0kczw48l5f92gq7s0-nasm-2.14
checking for references to /build/ in /nix/store/9c3x2633icjgldz0kczw48l5f92gq7s0-nasm-2.14...
/nix/store/9c3x2633icjgldz0kczw48l5f92gq7s0-nasm-2.14
```

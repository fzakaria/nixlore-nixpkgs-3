From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metabase: 0.28.6 -> 0.29.0
Date: Mon, 07 May 2018 07:24:04 +0000
Message-ID: <40075.c386981194@nixpkgs.nixlore.dev>
In-Reply-To: <40075@nixpkgs.nixlore.dev>
References: <40075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40075#issuecomment-386981194
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40075&attempt_id=18a0a554-8a2a-4d12-be5a-0d0a683beb41)

Attempted: metabase

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g8xdlgcypxvm6na8wj5cr93n7ka39q97-metabase-0.29.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g8xdlgcypxvm6na8wj5cr93n7ka39q97-metabase-0.29.0/bin
patching script interpreter paths in /nix/store/g8xdlgcypxvm6na8wj5cr93n7ka39q97-metabase-0.29.0
checking for references to /build in /nix/store/g8xdlgcypxvm6na8wj5cr93n7ka39q97-metabase-0.29.0...
/nix/store/g8xdlgcypxvm6na8wj5cr93n7ka39q97-metabase-0.29.0
```

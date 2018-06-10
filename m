From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack: 3.6.0 -> 3.6.1
Date: Sun, 10 Jun 2018 08:32:15 +0000
Message-ID: <41778.c396031486@nixpkgs.nixlore.dev>
In-Reply-To: <41778@nixpkgs.nixlore.dev>
References: <41778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41778#issuecomment-396031486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41778&attempt_id=c3d541ca-1e98-4b1d-8f06-6e93bdc0047c)

Attempted: nethack

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wichga30g97kj6ywgsnb8gz5zw5x55fs-nethack-3.6.1
shrinking /nix/store/wichga30g97kj6ywgsnb8gz5zw5x55fs-nethack-3.6.1/games/lib/nethackdir/recover
shrinking /nix/store/wichga30g97kj6ywgsnb8gz5zw5x55fs-nethack-3.6.1/games/lib/nethackdir/nethack
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wichga30g97kj6ywgsnb8gz5zw5x55fs-nethack-3.6.1/bin
patching script interpreter paths in /nix/store/wichga30g97kj6ywgsnb8gz5zw5x55fs-nethack-3.6.1
/nix/store/wichga30g97kj6ywgsnb8gz5zw5x55fs-nethack-3.6.1/games/nethack: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/wichga30g97kj6ywgsnb8gz5zw5x55fs-nethack-3.6.1...
/nix/store/wichga30g97kj6ywgsnb8gz5zw5x55fs-nethack-3.6.1
```

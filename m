From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.14 -> 1.14.1
Date: Sat, 07 Apr 2018 19:56:34 +0000
Message-ID: <38563.c379495118@nixpkgs.nixlore.dev>
In-Reply-To: <38563@nixpkgs.nixlore.dev>
References: <38563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38563#issuecomment-379495118
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38563&attempt_id=a897ea02-f2d8-439e-85d4-8d1adfb63ab8)

Attempted: gdbm

Partial log (click to expand)
```
shrinking /nix/store/mwd7m67zkm0n7w065q8j5flhwbxkaq75-gdbm-1.14.1/bin/gdbm_load
shrinking /nix/store/mwd7m67zkm0n7w065q8j5flhwbxkaq75-gdbm-1.14.1/bin/gdbmtool
shrinking /nix/store/mwd7m67zkm0n7w065q8j5flhwbxkaq75-gdbm-1.14.1/bin/gdbm_dump
shrinking /nix/store/mwd7m67zkm0n7w065q8j5flhwbxkaq75-gdbm-1.14.1/lib/libgdbm_compat.so.4.0.0
shrinking /nix/store/mwd7m67zkm0n7w065q8j5flhwbxkaq75-gdbm-1.14.1/lib/libgdbm.so.5.0.0
gzipping man pages under /nix/store/mwd7m67zkm0n7w065q8j5flhwbxkaq75-gdbm-1.14.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mwd7m67zkm0n7w065q8j5flhwbxkaq75-gdbm-1.14.1/lib  /nix/store/mwd7m67zkm0n7w065q8j5flhwbxkaq75-gdbm-1.14.1/bin
patching script interpreter paths in /nix/store/mwd7m67zkm0n7w065q8j5flhwbxkaq75-gdbm-1.14.1
checking for references to /tmp/nix-build-gdbm-1.14.1.drv-0 in /nix/store/mwd7m67zkm0n7w065q8j5flhwbxkaq75-gdbm-1.14.1...
```

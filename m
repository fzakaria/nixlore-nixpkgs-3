From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfig: 3.2.5b -> 3.2.7a
Date: Mon, 20 Aug 2018 05:20:10 +0000
Message-ID: <45354.c414200067@nixpkgs.nixlore.dev>
In-Reply-To: <45354@nixpkgs.nixlore.dev>
References: <45354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45354#issuecomment-414200067
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45354&attempt_id=6e1261c1-8602-4134-92ac-f7eb3115efa4)

Attempted: xfig

Partial log (click to expand)
```
make[1]: Leaving directory '/build/xfig-3.2.7a'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6ach400m7pgdv9frcfsl7dd8ziznp93z-xfig-3.2.7a
shrinking /nix/store/6ach400m7pgdv9frcfsl7dd8ziznp93z-xfig-3.2.7a/bin/.xfig-wrapped
gzipping man pages under /nix/store/6ach400m7pgdv9frcfsl7dd8ziznp93z-xfig-3.2.7a/share/man/
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6ach400m7pgdv9frcfsl7dd8ziznp93z-xfig-3.2.7a/bin
patching script interpreter paths in /nix/store/6ach400m7pgdv9frcfsl7dd8ziznp93z-xfig-3.2.7a
checking for references to /build in /nix/store/6ach400m7pgdv9frcfsl7dd8ziznp93z-xfig-3.2.7a...
/nix/store/6ach400m7pgdv9frcfsl7dd8ziznp93z-xfig-3.2.7a
```

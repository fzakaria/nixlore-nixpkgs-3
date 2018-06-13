From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoshimi: 1.5.8 -> 1.5.8.2
Date: Wed, 13 Jun 2018 15:52:37 +0000
Message-ID: <41925.c396988926@nixpkgs.nixlore.dev>
In-Reply-To: <41925@nixpkgs.nixlore.dev>
References: <41925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41925#issuecomment-396988926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41925&attempt_id=37534619-6462-4cf2-b9ab-34e63ca5b1e8)

Attempted: yoshimi

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/938926hws0r06v4vm1dfsw1r49f7an1x-yoshimi-1.5.8.2
shrinking /nix/store/938926hws0r06v4vm1dfsw1r49f7an1x-yoshimi-1.5.8.2/lib/lv2/yoshimi.lv2/yoshimi_lv2.so
shrinking /nix/store/938926hws0r06v4vm1dfsw1r49f7an1x-yoshimi-1.5.8.2/bin/yoshimi
gzipping man pages under /nix/store/938926hws0r06v4vm1dfsw1r49f7an1x-yoshimi-1.5.8.2/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/938926hws0r06v4vm1dfsw1r49f7an1x-yoshimi-1.5.8.2/lib  /nix/store/938926hws0r06v4vm1dfsw1r49f7an1x-yoshimi-1.5.8.2/bin
patching script interpreter paths in /nix/store/938926hws0r06v4vm1dfsw1r49f7an1x-yoshimi-1.5.8.2
checking for references to /build in /nix/store/938926hws0r06v4vm1dfsw1r49f7an1x-yoshimi-1.5.8.2...
```

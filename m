From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solvespace: 2.3-20170808 -> 2.3-20180906
Date: Sat, 06 Oct 2018 15:29:57 +0000
Message-ID: <47971.c427582885@nixpkgs.nixlore.dev>
In-Reply-To: <47971@nixpkgs.nixlore.dev>
References: <47971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47971#issuecomment-427582885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47971&attempt_id=aef32127-281c-4c73-9720-2c99d7be1ebb)

Attempted: solvespace

Partial log (click to expand)
```
Wrapping program /nix/store/ygg7z5fgj7kqvz75d6qibnrd3cwfpm00-solvespace-2.3-20180906/bin/solvespace
Wrapping program /nix/store/ygg7z5fgj7kqvz75d6qibnrd3cwfpm00-solvespace-2.3-20180906/bin/solvespace-cli
shrinking RPATHs of ELF executables and libraries in /nix/store/ygg7z5fgj7kqvz75d6qibnrd3cwfpm00-solvespace-2.3-20180906
shrinking /nix/store/ygg7z5fgj7kqvz75d6qibnrd3cwfpm00-solvespace-2.3-20180906/lib/libslvs.so.3.0
shrinking /nix/store/ygg7z5fgj7kqvz75d6qibnrd3cwfpm00-solvespace-2.3-20180906/bin/.solvespace-cli-wrapped
shrinking /nix/store/ygg7z5fgj7kqvz75d6qibnrd3cwfpm00-solvespace-2.3-20180906/bin/.solvespace-wrapped
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ygg7z5fgj7kqvz75d6qibnrd3cwfpm00-solvespace-2.3-20180906/lib  /nix/store/ygg7z5fgj7kqvz75d6qibnrd3cwfpm00-solvespace-2.3-20180906/bin
patching script interpreter paths in /nix/store/ygg7z5fgj7kqvz75d6qibnrd3cwfpm00-solvespace-2.3-20180906
checking for references to /build in /nix/store/ygg7z5fgj7kqvz75d6qibnrd3cwfpm00-solvespace-2.3-20180906...
```

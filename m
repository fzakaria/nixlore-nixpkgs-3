From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmmp: 1.2.3 -> 1.2.4
Date: Wed, 03 Oct 2018 11:18:11 +0000
Message-ID: <47730.c426599874@nixpkgs.nixlore.dev>
In-Reply-To: <47730@nixpkgs.nixlore.dev>
References: <47730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47730#issuecomment-426599874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47730&attempt_id=56d890b7-7757-42ca-95c6-11148d1a43fc)

Attempted: qmmp

Partial log (click to expand)
```
shrinking /nix/store/1135v69l4sja2lqgp05bh5zlfrd1lywx-qmmp-1.2.4/lib/qmmp/PlayListFormats/libxspfplaylistformat.so
shrinking /nix/store/1135v69l4sja2lqgp05bh5zlfrd1lywx-qmmp-1.2.4/lib/qmmp/PlayListFormats/libplsplaylistformat.so
shrinking /nix/store/1135v69l4sja2lqgp05bh5zlfrd1lywx-qmmp-1.2.4/lib/qmmp/PlayListFormats/libm3uplaylistformat.so
shrinking /nix/store/1135v69l4sja2lqgp05bh5zlfrd1lywx-qmmp-1.2.4/lib/libqmmpui.so.1.2.4
shrinking /nix/store/1135v69l4sja2lqgp05bh5zlfrd1lywx-qmmp-1.2.4/lib/libqmmp.so.1.2.4
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1135v69l4sja2lqgp05bh5zlfrd1lywx-qmmp-1.2.4/lib  /nix/store/1135v69l4sja2lqgp05bh5zlfrd1lywx-qmmp-1.2.4/bin
patching script interpreter paths in /nix/store/1135v69l4sja2lqgp05bh5zlfrd1lywx-qmmp-1.2.4
checking for references to /build in /nix/store/1135v69l4sja2lqgp05bh5zlfrd1lywx-qmmp-1.2.4...
postPatchMkspecs
```

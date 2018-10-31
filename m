From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] deepin: add update script and update some packages
Date: Wed, 31 Oct 2018 00:32:58 +0000
Message-ID: <49499.c434519620@nixpkgs.nixlore.dev>
In-Reply-To: <49499@nixpkgs.nixlore.dev>
References: <49499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49499#issuecomment-434519620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49499&attempt_id=9b695f0a-2a6a-45cb-9189-22b53b17497a)

Attempted: deepin.dde-api, deepin.dde-daemon, deepin.dde-qt-dbus-factory, deepin.dde-session-ui, deepin.deepin-desktop-base, deepin.deepin-desktop-schemas, deepin.deepin-image-viewer, deepin.deepin-movie-reborn, deepin.deepin-terminal, deepin.dtkcore, deepin.dtkwidget, deepin.go-gir-generator, deepin.go-lib, deepin.qt5dxcb-plugin, deepin.qt5integration

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/z286b7r5l8yyyfg29g3jxk30fn5ypygs-deepin-movie-reborn-3.2.13
shrinking /nix/store/z286b7r5l8yyyfg29g3jxk30fn5ypygs-deepin-movie-reborn-3.2.13/lib/libdmr.so.0.1.0
shrinking /nix/store/z286b7r5l8yyyfg29g3jxk30fn5ypygs-deepin-movie-reborn-3.2.13/bin/deepin-movie
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z286b7r5l8yyyfg29g3jxk30fn5ypygs-deepin-movie-reborn-3.2.13/lib  /nix/store/z286b7r5l8yyyfg29g3jxk30fn5ypygs-deepin-movie-reborn-3.2.13/bin
patching script interpreter paths in /nix/store/z286b7r5l8yyyfg29g3jxk30fn5ypygs-deepin-movie-reborn-3.2.13
checking for references to /build in /nix/store/z286b7r5l8yyyfg29g3jxk30fn5ypygs-deepin-movie-reborn-3.2.13...
postPatchMkspecs
postPatchMkspecs
error: build of '/nix/store/1n865gdav2rcwjl3wbiwaknm5spri0xz-dde-session-ui-4.6.0.drv', '/nix/store/28kxrq64k55zfx1wqir7yzfv8pnw03zy-dde-api-3.2.0.drv', '/nix/store/2d33klhgqvx5v96g15wnhwdmvz4n0aw0-deepin-desktop-base-2018.10.29.drv', '/nix/store/4lr35j9swgqd0dv7mayhpqy5vjpmbs0w-deepin-image-viewer-1.3.0.drv', '/nix/store/4mlszc0chvvll002jivwf5mwm11sg7zq-deepin-terminal-3.0.8.drv', '/nix/store/p2xfzwsvcl1m7462d9siq79sqj32xppz-dde-daemon-3.3.0.drv', '/nix/store/zd5j0id9yx13wyl9yajqrfs1j5kmvdca-deepin-desktop-schemas-3.3.0.drv' failed
```

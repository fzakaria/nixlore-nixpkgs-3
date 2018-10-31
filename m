From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] deepin: add update script and update some packages
Date: Wed, 31 Oct 2018 03:58:48 +0000
Message-ID: <49499.c434553069@nixpkgs.nixlore.dev>
In-Reply-To: <49499@nixpkgs.nixlore.dev>
References: <49499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49499#issuecomment-434553069
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49499&attempt_id=2218e82f-8fa9-4a5d-a756-843061f87fc8)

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
error: build of '/nix/store/269nq79mp2brsyh993pykp7jh5sv2jmr-dde-daemon-3.3.0.drv', '/nix/store/4lr35j9swgqd0dv7mayhpqy5vjpmbs0w-deepin-image-viewer-1.3.0.drv' failed
```

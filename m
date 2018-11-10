From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] deepin: add update script and update some packages
Date: Sat, 10 Nov 2018 14:57:41 +0000
Message-ID: <49499.c437589515@nixpkgs.nixlore.dev>
In-Reply-To: <49499@nixpkgs.nixlore.dev>
References: <49499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49499#issuecomment-437589515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49499&attempt_id=93ea4852-fb4b-432d-9cd6-70c9eb1b7f35)

Attempted: deepin.dde-api, deepin.dde-daemon, deepin.dde-qt-dbus-factory, deepin.dde-session-ui, deepin.deepin-desktop-base, deepin.deepin-desktop-schemas, deepin.deepin-movie-reborn, deepin.deepin-terminal, deepin.dtkcore, deepin.dtkwidget, deepin.go-gir-generator, deepin.go-lib, deepin.qt5dxcb-plugin, deepin.qt5integration, deepin.deepin-gtk-theme, deepin.deepin-icon-theme, deepin.deepin-wm, deepin.deepin-mutter

The following builds were skipped because they don't evaluate on aarch64-linux: deepin.deepin-image-viewer

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mlp7cz3f222ip2yvdrkfjisx3ski9s43-deepin-movie-reborn-3.2.14
shrinking /nix/store/mlp7cz3f222ip2yvdrkfjisx3ski9s43-deepin-movie-reborn-3.2.14/lib/libdmr.so.0.1.0
shrinking /nix/store/mlp7cz3f222ip2yvdrkfjisx3ski9s43-deepin-movie-reborn-3.2.14/bin/deepin-movie
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mlp7cz3f222ip2yvdrkfjisx3ski9s43-deepin-movie-reborn-3.2.14/lib  /nix/store/mlp7cz3f222ip2yvdrkfjisx3ski9s43-deepin-movie-reborn-3.2.14/bin
patching script interpreter paths in /nix/store/mlp7cz3f222ip2yvdrkfjisx3ski9s43-deepin-movie-reborn-3.2.14
checking for references to /build in /nix/store/mlp7cz3f222ip2yvdrkfjisx3ski9s43-deepin-movie-reborn-3.2.14...
postPatchMkspecs
postPatchMkspecs
```

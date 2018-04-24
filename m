From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-dock: 0.7.4 -> 0.7.5
Date: Tue, 24 Apr 2018 19:43:07 +0000
Message-ID: <39418.c384055642@nixpkgs.nixlore.dev>
In-Reply-To: <39418@nixpkgs.nixlore.dev>
References: <39418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39418#issuecomment-384055642
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39418&attempt_id=96f93671-db06-4ed1-b91b-69763b1c3c1b)

Attempted: latte-dock

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/8165fc87bwnzbybdixs753v2pxvi9dmm-latte-dock-0.7.5
shrinking /nix/store/8165fc87bwnzbybdixs753v2pxvi9dmm-latte-dock-0.7.5/bin/latte-dock
shrinking /nix/store/8165fc87bwnzbybdixs753v2pxvi9dmm-latte-dock-0.7.5/lib/qt-5.10/qml/org/kde/latte/liblattedockplugin.so
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8165fc87bwnzbybdixs753v2pxvi9dmm-latte-dock-0.7.5/lib  /nix/store/8165fc87bwnzbybdixs753v2pxvi9dmm-latte-dock-0.7.5/bin
patching script interpreter paths in /nix/store/8165fc87bwnzbybdixs753v2pxvi9dmm-latte-dock-0.7.5
checking for references to /build in /nix/store/8165fc87bwnzbybdixs753v2pxvi9dmm-latte-dock-0.7.5...
postPatchMkspecs
postPatchMkspecs
/nix/store/8165fc87bwnzbybdixs753v2pxvi9dmm-latte-dock-0.7.5
```

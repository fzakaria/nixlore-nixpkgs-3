From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update: latte-dock 0.7.5 -> 0.8.0
Date: Thu, 09 Aug 2018 06:50:47 +0000
Message-ID: <44644.c411655676@nixpkgs.nixlore.dev>
In-Reply-To: <44644@nixpkgs.nixlore.dev>
References: <44644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44644#issuecomment-411655676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44644&attempt_id=d50fc462-3522-42dc-94f3-5ee75edaafc0)

Attempted: latte-dock

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/0dswkgbxqv1rd13aqax5m3d2xxsn0r33-latte-dock-0.8.0
shrinking /nix/store/0dswkgbxqv1rd13aqax5m3d2xxsn0r33-latte-dock-0.8.0/bin/latte-dock
shrinking /nix/store/0dswkgbxqv1rd13aqax5m3d2xxsn0r33-latte-dock-0.8.0/lib/qt-5.11/plugins/plasma_containmentactions_lattecontextmenu.so
shrinking /nix/store/0dswkgbxqv1rd13aqax5m3d2xxsn0r33-latte-dock-0.8.0/lib/qt-5.11/qml/org/kde/latte/liblattedockplugin.so
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0dswkgbxqv1rd13aqax5m3d2xxsn0r33-latte-dock-0.8.0/lib  /nix/store/0dswkgbxqv1rd13aqax5m3d2xxsn0r33-latte-dock-0.8.0/bin
patching script interpreter paths in /nix/store/0dswkgbxqv1rd13aqax5m3d2xxsn0r33-latte-dock-0.8.0
checking for references to /build in /nix/store/0dswkgbxqv1rd13aqax5m3d2xxsn0r33-latte-dock-0.8.0...
postPatchMkspecs
postPatchMkspecs
```

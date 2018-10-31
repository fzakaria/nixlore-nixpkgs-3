From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] deepin: add update script and update some packages
Date: Wed, 31 Oct 2018 01:08:49 +0000
Message-ID: <49499.c434525551@nixpkgs.nixlore.dev>
In-Reply-To: <49499@nixpkgs.nixlore.dev>
References: <49499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49499#issuecomment-434525551
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49499&attempt_id=5da4fc93-2eac-4362-8138-c787cc115efa)

Attempted: deepin.dde-api, deepin.dde-daemon, deepin.dde-qt-dbus-factory, deepin.dde-session-ui, deepin.deepin-desktop-base, deepin.deepin-desktop-schemas, deepin.deepin-image-viewer, deepin.deepin-movie-reborn, deepin.deepin-terminal, deepin.dtkcore, deepin.dtkwidget, deepin.go-gir-generator, deepin.go-lib, deepin.qt5dxcb-plugin, deepin.qt5integration

Partial log (click to expand)
```
shrinking /nix/store/0p9hkn36bv3aqyg1nh8jk73xy6dwz6h7-deepin-image-viewer-1.3.0/lib/qt-5.11/plugins/imageformats/libxfreeimage.so
shrinking /nix/store/0p9hkn36bv3aqyg1nh8jk73xy6dwz6h7-deepin-image-viewer-1.3.0/lib/qt-5.11/plugins/imageformats/libxraw.so
shrinking /nix/store/0p9hkn36bv3aqyg1nh8jk73xy6dwz6h7-deepin-image-viewer-1.3.0/bin/deepin-image-viewer
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0p9hkn36bv3aqyg1nh8jk73xy6dwz6h7-deepin-image-viewer-1.3.0/lib  /nix/store/0p9hkn36bv3aqyg1nh8jk73xy6dwz6h7-deepin-image-viewer-1.3.0/bin
patching script interpreter paths in /nix/store/0p9hkn36bv3aqyg1nh8jk73xy6dwz6h7-deepin-image-viewer-1.3.0
checking for references to /build in /nix/store/0p9hkn36bv3aqyg1nh8jk73xy6dwz6h7-deepin-image-viewer-1.3.0...
postPatchMkspecs
postPatchMkspecs
error: build of '/nix/store/18vhi56zxysx2sh0i85mkxsh7x734apr-deepin-terminal-3.0.8.drv', '/nix/store/1dhi4yd3ad42nv2774bp10mjw8q8bbk4-dde-session-ui-4.6.0.drv', '/nix/store/9srimbnnzw0y6zskkxgx1nfmhn7nqnl7-dde-daemon-3.3.0.drv', '/nix/store/ih7c1s5099a8snzldhbbab3f87g00xrg-deepin-desktop-schemas-3.3.0.drv', '/nix/store/khd3j4aapc8svlxzkvfvw7yfyscmkzba-deepin-desktop-base-2018.10.29.drv', '/nix/store/li27pjrw7pcvazc4fymnwglvdd9yidnk-dde-api-3.2.0.drv' failed
```

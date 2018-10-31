From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] deepin: add update script and update some packages
Date: Wed, 31 Oct 2018 04:30:22 +0000
Message-ID: <49499.c434557321@nixpkgs.nixlore.dev>
In-Reply-To: <49499@nixpkgs.nixlore.dev>
References: <49499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49499#issuecomment-434557321
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49499&attempt_id=bb4f40cb-12cf-4685-9c39-1237dfbebaa0)

Attempted: deepin.dde-api, deepin.dde-daemon, deepin.dde-qt-dbus-factory, deepin.dde-session-ui, deepin.deepin-desktop-base, deepin.deepin-desktop-schemas, deepin.deepin-image-viewer, deepin.deepin-movie-reborn, deepin.deepin-terminal, deepin.dtkcore, deepin.dtkwidget, deepin.go-gir-generator, deepin.go-lib, deepin.qt5dxcb-plugin, deepin.qt5integration

Partial log (click to expand)
```
shrinking /nix/store/q24q6a6ycbhfsmfs79ahak6rwpvpl9fv-dde-session-ui-4.6.0/bin/lightdm-deepin-greeter
shrinking /nix/store/q24q6a6ycbhfsmfs79ahak6rwpvpl9fv-dde-session-ui-4.6.0/bin/dde-switchtogreeter
shrinking /nix/store/q24q6a6ycbhfsmfs79ahak6rwpvpl9fv-dde-session-ui-4.6.0/bin/dmemory-warning-dialog
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q24q6a6ycbhfsmfs79ahak6rwpvpl9fv-dde-session-ui-4.6.0/lib  /nix/store/q24q6a6ycbhfsmfs79ahak6rwpvpl9fv-dde-session-ui-4.6.0/bin
patching script interpreter paths in /nix/store/q24q6a6ycbhfsmfs79ahak6rwpvpl9fv-dde-session-ui-4.6.0
checking for references to /build in /nix/store/q24q6a6ycbhfsmfs79ahak6rwpvpl9fv-dde-session-ui-4.6.0...
postPatchMkspecs
postPatchMkspecs
error: build of '/nix/store/yn0ivn1zlz2qw9z5kq96s4d3kyh0l8rm-dde-daemon-3.3.0.drv' failed
```

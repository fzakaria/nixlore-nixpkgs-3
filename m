From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.15.0 -> 1.16.0
Date: Fri, 31 Aug 2018 00:56:27 +0000
Message-ID: <45795.c417515297@nixpkgs.nixlore.dev>
In-Reply-To: <45795@nixpkgs.nixlore.dev>
References: <45795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45795#issuecomment-417515297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45795&attempt_id=495e7eb6-9333-42c2-b2dc-6d4be2f0abad)

Attempted: xwayland, kdeFrameworks.kwayland, qt5.qtwayland

Partial log (click to expand)
```
checking for references to /build in /nix/store/bq7vdjznxqhn7w4gbkn24glzl7iwyjrg-qtwayland-5.11.1-bin...
postPatchMkspecs
fixQtModulePaths: Fixing module paths in `/nix/store/47rmf00l513dpx29xj2lz80r7x6125s9-qtwayland-5.11.1-dev/mkspecs/modules/qt_lib_waylandcompositor_private.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/47rmf00l513dpx29xj2lz80r7x6125s9-qtwayland-5.11.1-dev/mkspecs/modules/qt_lib_waylandcompositor.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/47rmf00l513dpx29xj2lz80r7x6125s9-qtwayland-5.11.1-dev/mkspecs/modules/qt_lib_waylandclient_private.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/47rmf00l513dpx29xj2lz80r7x6125s9-qtwayland-5.11.1-dev/mkspecs/modules/qt_lib_waylandclient.pri'...
postPatchMkspecs
/nix/store/w5mn40j4jsdxkbjcig3ii4vp264l292f-xwayland-1.19.6
/nix/store/rk494cly84h90lgvnqppmypbbnl397k9-kwayland-5.49.0-bin
/nix/store/04i7pjfzsanbil1clvzjzsikcsiy2fjc-qtwayland-5.11.1
```

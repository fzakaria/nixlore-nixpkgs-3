From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.15.0 -> 1.16.0
Date: Thu, 30 Aug 2018 23:20:16 +0000
Message-ID: <45795.c417498600@nixpkgs.nixlore.dev>
In-Reply-To: <45795@nixpkgs.nixlore.dev>
References: <45795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45795#issuecomment-417498600
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45795&attempt_id=fed0a0f0-0223-46af-8722-bb8f077c0f1d)

Attempted: xwayland, kdeFrameworks.kwayland, qt5.qtwayland

Partial log (click to expand)
```
checking for references to /build in /nix/store/477b526d0bw38dwgmvz0k1qzqqij6n0n-qtwayland-5.11.1-bin...
postPatchMkspecs
fixQtModulePaths: Fixing module paths in `/nix/store/1i19cy381wkd5cxv3b8l7lzkjrd0c00x-qtwayland-5.11.1-dev/mkspecs/modules/qt_lib_waylandclient_private.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/1i19cy381wkd5cxv3b8l7lzkjrd0c00x-qtwayland-5.11.1-dev/mkspecs/modules/qt_lib_waylandcompositor_private.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/1i19cy381wkd5cxv3b8l7lzkjrd0c00x-qtwayland-5.11.1-dev/mkspecs/modules/qt_lib_waylandclient.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/1i19cy381wkd5cxv3b8l7lzkjrd0c00x-qtwayland-5.11.1-dev/mkspecs/modules/qt_lib_waylandcompositor.pri'...
postPatchMkspecs
/nix/store/ivv8avfl6qgxnhzxc7m2dc8y60sybzwg-xwayland-1.19.6
/nix/store/s6nhg2zjbn0pslrf4rajqcm9m044s978-kwayland-5.49.0-bin
/nix/store/69lyk3521hgf62mp80ddch1p60zvq2bh-qtwayland-5.11.1
```

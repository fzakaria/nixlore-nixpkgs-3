From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC/RDY] flent: add manpage + init http-getter
Date: Fri, 08 Jun 2018 10:09:04 +0000
Message-ID: <41614.c395715919@nixpkgs.nixlore.dev>
In-Reply-To: <41614@nixpkgs.nixlore.dev>
References: <41614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41614#issuecomment-395715919
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41614&attempt_id=778a1cf9-7cf6-4398-88d7-6e29b681cd42)

Attempted: flent

Partial log (click to expand)
```
checking for references to /build in /nix/store/y1071aid72sabrhllhdgrallsixw8ncx-qtwebkit-5.9.1-dev...
postPatchMkspecs
fixQtModulePaths: Fixing module paths in `/nix/store/y1071aid72sabrhllhdgrallsixw8ncx-qtwebkit-5.9.1-dev/mkspecs/modules/qt_lib_webkitwidgets.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/y1071aid72sabrhllhdgrallsixw8ncx-qtwebkit-5.9.1-dev/mkspecs/modules/qt_lib_webkitwidgets_private.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/y1071aid72sabrhllhdgrallsixw8ncx-qtwebkit-5.9.1-dev/mkspecs/modules/qt_lib_webkit.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/y1071aid72sabrhllhdgrallsixw8ncx-qtwebkit-5.9.1-dev/mkspecs/modules/qt_lib_webkit_private.pri'...
postPatchMkspecs
cannot build derivation '/nix/store/4yfavrkhw7q1g4qf2sznm17kzpps0jja-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lrvl9x8rp803rwd51bi96n4jdk38nzcc-flent-1.2.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/lrvl9x8rp803rwd51bi96n4jdk38nzcc-flent-1.2.2.drv' failed
```

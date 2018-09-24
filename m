From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inkscape, libreoffice-still: fixup to avoid needing to use old poppler
Date: Mon, 24 Sep 2018 06:00:43 +0000
Message-ID: <47261.c423882669@nixpkgs.nixlore.dev>
In-Reply-To: <47261@nixpkgs.nixlore.dev>
References: <47261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47261#issuecomment-423882669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47261&attempt_id=b990a4ab-deb9-47f7-8cf6-8f776c9f1a11)

Attempted: inkscape

The following builds were skipped because they don't evaluate on aarch64-linux: libreoffice-still

Partial log (click to expand)
```
[ 75%] Building CXX object src/CMakeFiles/inkscape_base.dir/widgets/measure-toolbar.cpp.o
[ 75%] Building CXX object src/CMakeFiles/inkscape_base.dir/widgets/mesh-toolbar.cpp.o
[ 75%] Building CXX object src/CMakeFiles/inkscape_base.dir/widgets/lpe-toolbar.cpp.o
[ 75%] Building CXX object src/CMakeFiles/inkscape_base.dir/widgets/pencil-toolbar.cpp.o
[ 76%] Building CXX object src/CMakeFiles/inkscape_base.dir/widgets/node-toolbar.cpp.o
[ 76%] Building CXX object src/CMakeFiles/inkscape_base.dir/widgets/rect-toolbar.cpp.o
[ 76%] Building CXX object src/CMakeFiles/inkscape_base.dir/widgets/spiral-toolbar.cpp.o
[ 76%] Building CXX object src/CMakeFiles/inkscape_base.dir/widgets/spray-toolbar.cpp.o
building of '/nix/store/0kpw4jprbswryq095q8cp4kxfni266ga-inkscape-0.92.3.drv' timed out after 3600 seconds
error: build of '/nix/store/0kpw4jprbswryq095q8cp4kxfni266ga-inkscape-0.92.3.drv' failed
```

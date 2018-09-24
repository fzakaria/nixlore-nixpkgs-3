From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inkscape, libreoffice-still: fixup to avoid needing to use old poppler
Date: Mon, 24 Sep 2018 05:14:37 +0000
Message-ID: <47261.c423878520@nixpkgs.nixlore.dev>
In-Reply-To: <47261@nixpkgs.nixlore.dev>
References: <47261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47261#issuecomment-423878520
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47261&attempt_id=24e436cb-5bc6-4ac1-a3a1-1921e8a968a2)

Attempted: inkscape

The following builds were skipped because they don't evaluate on aarch64-linux: libreoffice-still

Partial log (click to expand)
```
[ 89%] Building CXX object src/CMakeFiles/inkscape_base.dir/style.cpp.o
[ 89%] Building CXX object src/CMakeFiles/inkscape_base.dir/svg-view-widget.cpp.o
[ 89%] Building CXX object src/CMakeFiles/inkscape_base.dir/style-internal.cpp.o
[ 89%] Building CXX object src/CMakeFiles/inkscape_base.dir/snapper.cpp.o
[ 89%] Building CXX object src/CMakeFiles/inkscape_base.dir/snapped-point.cpp.o
[ 90%] Building CXX object src/CMakeFiles/inkscape_base.dir/svg-view.cpp.o
[ 90%] Building CXX object src/CMakeFiles/inkscape_base.dir/text-editing.cpp.o
[ 90%] Building CXX object src/CMakeFiles/inkscape_base.dir/text-chemistry.cpp.o
building of '/nix/store/lkgvh4xy4yca1y06hjzj5kd8ah1hyl80-inkscape-0.92.3.drv' timed out after 3600 seconds
error: build of '/nix/store/lkgvh4xy4yca1y06hjzj5kd8ah1hyl80-inkscape-0.92.3.drv' failed
```

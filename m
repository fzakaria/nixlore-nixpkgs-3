From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adapta-gtk-theme: 3.93.1.18 -> 3.93.1.22
Date: Wed, 20 Jun 2018 00:54:20 +0000
Message-ID: <42285.c398590212@nixpkgs.nixlore.dev>
In-Reply-To: <42285@nixpkgs.nixlore.dev>
References: <42285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42285#issuecomment-398590212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42285&attempt_id=ee2a959c-4b21-4d0b-b364-80101e68f7fe)

Attempted: adapta-gtk-theme

Partial log (click to expand)
```
[ 89%] Building CXX object src/CMakeFiles/inkscape_base.dir/text-editing.cpp.o
[ 89%] Building CXX object src/CMakeFiles/inkscape_base.dir/text-chemistry.cpp.o
[ 90%] Building CXX object src/CMakeFiles/inkscape_base.dir/svg-view.cpp.o
[ 90%] Building CXX object src/CMakeFiles/inkscape_base.dir/transf_mat_3x4.cpp.o
[ 90%] Building CXX object src/CMakeFiles/inkscape_base.dir/svg-view-widget.cpp.o
[ 90%] Building CXX object src/CMakeFiles/inkscape_base.dir/style.cpp.o
[ 90%] Building CXX object src/CMakeFiles/inkscape_base.dir/style-internal.cpp.o
building of '/nix/store/n5h5ijmmgra73a8kyr6f59vcp61akhz0-inkscape-0.92.3.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/1dccbm1406n7q3v7nfarn9pjsq0fl6z0-adapta-gtk-theme-3.93.1.22.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1dccbm1406n7q3v7nfarn9pjsq0fl6z0-adapta-gtk-theme-3.93.1.22.drv' failed
```

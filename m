From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: fix incorrect sha256
Date: Sat, 24 Mar 2018 11:48:40 +0000
Message-ID: <37728.c375878321@nixpkgs.nixlore.dev>
In-Reply-To: <37728@nixpkgs.nixlore.dev>
References: <37728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37728#issuecomment-375878321
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37728&attempt_id=1f7c5538-87fe-4be0-b867-2bee92e7741c)

Attempted: krita

Partial log (click to expand)
```
[ 21%] Building CXX object libs/image/CMakeFiles/kritaimage.dir/kis_idle_watcher.cpp.o
[ 21%] Building CXX object libs/image/CMakeFiles/kritaimage.dir/kis_psd_layer_style.cpp.o
[ 21%] Building CXX object libs/image/CMakeFiles/kritaimage.dir/kis_layer_properties_icons.cpp.o
[ 21%] Building CXX object libs/image/CMakeFiles/kritaimage.dir/layerstyles/kis_multiple_projection.cpp.o
[ 21%] Building CXX object libs/image/CMakeFiles/kritaimage.dir/layerstyles/kis_layer_style_filter.cpp.o
[ 21%] Building CXX object libs/image/CMakeFiles/kritaimage.dir/layerstyles/kis_layer_style_filter_environment.cpp.o
[ 21%] Building CXX object libs/image/CMakeFiles/kritaimage.dir/layerstyles/kis_layer_style_filter_projection_plane.cpp.o
[ 21%] Building CXX object libs/image/CMakeFiles/kritaimage.dir/layerstyles/kis_layer_style_projection_plane.cpp.o
building of '/nix/store/z8whkrhs8g00wqkqm1axxbzcnig4r6lf-krita-4.0.0.drv' timed out after 3600 seconds
error: build of '/nix/store/z8whkrhs8g00wqkqm1axxbzcnig4r6lf-krita-4.0.0.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: 3.3.3 -> 4.0.0
Date: Tue, 20 Mar 2018 18:25:16 +0000
Message-ID: <37461.c374706416@nixpkgs.nixlore.dev>
In-Reply-To: <37461@nixpkgs.nixlore.dev>
References: <37461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37461#issuecomment-374706416
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37461&attempt_id=6d56a8c7-075c-4de2-aaf9-0142861a8d97)

Attempted: krita

Partial log (click to expand)
```
[ 21%] Building CXX object libs/image/CMakeFiles/kritaimage.dir/kis_layer_properties_icons.cpp.o
[ 21%] Building CXX object libs/image/CMakeFiles/kritaimage.dir/layerstyles/kis_multiple_projection.cpp.o
[ 21%] Building CXX object libs/image/CMakeFiles/kritaimage.dir/layerstyles/kis_layer_style_filter.cpp.o
[ 21%] Building CXX object libs/image/CMakeFiles/kritaimage.dir/layerstyles/kis_layer_style_filter_environment.cpp.o
[ 21%] Building CXX object libs/image/CMakeFiles/kritaimage.dir/layerstyles/kis_layer_style_filter_projection_plane.cpp.o
[ 21%] Building CXX object libs/image/CMakeFiles/kritaimage.dir/layerstyles/kis_layer_style_projection_plane.cpp.o
[ 21%] Building CXX object libs/image/CMakeFiles/kritaimage.dir/layerstyles/kis_ls_drop_shadow_filter.cpp.o
[ 21%] Building CXX object libs/image/CMakeFiles/kritaimage.dir/layerstyles/kis_ls_satin_filter.cpp.o
building of '/nix/store/nfb5fpm7ra06blqkdfz58ylpmrkx7hiq-krita-4.0.0.drv' timed out after 3600 seconds
error: build of '/nix/store/nfb5fpm7ra06blqkdfz58ylpmrkx7hiq-krita-4.0.0.drv' failed
```

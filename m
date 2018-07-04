From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: 5.13.0 -> 5.13.2
Date: Wed, 04 Jul 2018 19:35:54 +0000
Message-ID: <42768.c402548164@nixpkgs.nixlore.dev>
In-Reply-To: <42768@nixpkgs.nixlore.dev>
References: <42768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42768#issuecomment-402548164
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42768&attempt_id=e2f000fd-3af8-46c1-a476-01848e557421)

Attempted: plasma-desktop, sddm-kcm

Partial log (click to expand)
```
[ 65%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/graphics/qt/ImageDecoderQt.cpp.o
[ 65%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/graphics/qt/ImageQt.cpp.o
[ 65%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/graphics/qt/IntPointQt.cpp.o
[ 65%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/graphics/qt/IntRectQt.cpp.o
building of '/nix/store/3cczbqjlp4d2wzjqxl6r4k96v3wk3mgv-qtwebkit-5.212-alpha-01-26-2018.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/na42ix71rx0jnsb87hdbzk8kz4phi4qq-libksysguard-5.13.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bjbjiz833gpyfqjpsd3nqvnbxjp5fgz0-ksysguard-5.13.2.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/zz6gn05b4cgfw7hxwysnp3p28a8lxgln-plasma-workspace-5.13.2.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/k55wzq2ja74i3jfymvysla13fchnp8fi-plasma-desktop-5.13.2.drv': 16 dependencies couldn't be built
error: build of '/nix/store/3d2mzbivm1gf9qi64lp4z3fv6xd3vv43-sddm-kcm-5.13.2.drv', '/nix/store/k55wzq2ja74i3jfymvysla13fchnp8fi-plasma-desktop-5.13.2.drv' failed
```

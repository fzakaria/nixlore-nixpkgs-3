From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud-client: 2.4.1 -> 2.4.2
Date: Sat, 21 Jul 2018 22:30:03 +0000
Message-ID: <43922.c406827496@nixpkgs.nixlore.dev>
In-Reply-To: <43922@nixpkgs.nixlore.dev>
References: <43922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43922#issuecomment-406827496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43922&attempt_id=0cbdbce2-af15-426e-abba-4e6dd3a6bcb9)

Attempted: owncloud-client

Partial log (click to expand)
```
[ 65%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/graphics/texmap/BitmapTextureImageBuffer.cpp.o
[ 65%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/graphics/qt/ColorQt.cpp.o
[ 65%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/graphics/qt/FloatPointQt.cpp.o
[ 65%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/graphics/qt/FloatRectQt.cpp.o
[ 65%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/graphics/qt/FloatSizeQt.cpp.o
[ 65%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/graphics/qt/FontCacheQt.cpp.o
[ 65%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/graphics/qt/FontCascadeQt.cpp.o
building of '/nix/store/d5658dz3dl79a58334y66gm1n1rk87xc-qtwebkit-5.212-alpha-01-26-2018.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/pfr0nk0ydw23v8fzy4wrzydv6rs1rp83-owncloud-client-2.4.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/pfr0nk0ydw23v8fzy4wrzydv6rs1rp83-owncloud-client-2.4.2.drv' failed
```

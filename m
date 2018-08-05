From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: 18.06.02 -> 18.08
Date: Sun, 05 Aug 2018 17:41:40 +0000
Message-ID: <44463.c410535896@nixpkgs.nixlore.dev>
In-Reply-To: <44463@nixpkgs.nixlore.dev>
References: <44463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44463#issuecomment-410535896
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44463&attempt_id=5a85cf5d-cf28-434b-9674-57b7be01d5c4)

Attempted: shotcut

Partial log (click to expand)
```
[ 66%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/qt/RenderThemeQStyle.cpp.o
[ 66%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/qt/RenderThemeQt.cpp.o
[ 66%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/qt/RenderThemeQtMobile.cpp.o
[ 66%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/qt/ScrollViewQt.cpp.o
[ 66%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/qt/ScrollbarThemeQStyle.cpp.o
[ 66%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/qt/ScrollbarThemeQt.cpp.o
[ 66%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/qt/SharedBufferQt.cpp.o
building of '/nix/store/cmhca5b17ycaihg9awzd5qkshsn3qwgr-qtwebkit-5.212-alpha-01-26-2018.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/hkw5npyydby0s13y5yjfkz85c3yavgwg-shotcut-18.08.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hkw5npyydby0s13y5yjfkz85c3yavgwg-shotcut-18.08.drv' failed
```

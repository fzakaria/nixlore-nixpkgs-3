From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copyq: 3.3.1 -> 3.5.0
Date: Mon, 18 Jun 2018 09:10:55 +0000
Message-ID: <42100.c397990940@nixpkgs.nixlore.dev>
In-Reply-To: <42100@nixpkgs.nixlore.dev>
References: <42100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42100#issuecomment-397990940
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42100&attempt_id=42ab29d5-526a-4a78-88b4-d8b4ff58f1e7)

Attempted: copyq

Partial log (click to expand)
```
[ 58%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/audio/Distance.cpp.o
[ 58%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/graphics/IntRect.cpp.o
[ 58%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/graphics/Color.cpp.o
[ 58%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/graphics/CrossfadeGeneratedImage.cpp.o
[ 58%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/graphics/PlatformTimeRanges.cpp.o
[ 58%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/graphics/Pattern.cpp.o
[ 58%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/graphics/Region.cpp.o
building of '/nix/store/gicrp417z4r2xzlgdfdgg4j4z3r3g98r-qtwebkit-5.212-alpha-01-26-2018.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/rpyjw7lzipzndschp87fhq4nbs4wl68v-CopyQ-3.5.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/rpyjw7lzipzndschp87fhq4nbs4wl68v-CopyQ-3.5.0.drv' failed
```

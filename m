From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadence: init at 0.9.0
Date: Sat, 04 Aug 2018 21:35:42 +0000
Message-ID: <44281.c410479055@nixpkgs.nixlore.dev>
In-Reply-To: <44281@nixpkgs.nixlore.dev>
References: <44281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44281#issuecomment-410479055
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44281&attempt_id=b9ab049c-7396-4732-8670-6ed2150ee147)

Attempted: cadence

Partial log (click to expand)
```
[ 59%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/graphics/transforms/TranslateTransformOperation.cpp.o
[ 59%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/graphics/filters/FESpecularLighting.cpp.o
[ 59%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/graphics/cpu/arm/filters/FELightingNEON.cpp.o
[ 59%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/mediastream/MediaStreamPrivate.cpp.o
[ 59%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/mediastream/MediaStreamTrackPrivate.cpp.o
[ 59%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/graphics/WidthIterator.cpp.o
building of '/nix/store/cmhca5b17ycaihg9awzd5qkshsn3qwgr-qtwebkit-5.212-alpha-01-26-2018.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/6jnq28sryr4av0lkvpi0j6jcp22m70m7-python3.6-PyQt-5.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ppl9a1dvzdyz4a9vr166aklhk7ka84j2-cadence.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ppl9a1dvzdyz4a9vr166aklhk7ka84j2-cadence.drv' failed
```

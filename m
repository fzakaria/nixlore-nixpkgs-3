From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: 18.06.02 -> 18.08
Date: Sat, 04 Aug 2018 19:34:29 +0000
Message-ID: <44463.c410472666@nixpkgs.nixlore.dev>
In-Reply-To: <44463@nixpkgs.nixlore.dev>
References: <44463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44463#issuecomment-410472666
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44463&attempt_id=4f3bc22c-c2e9-4795-bd27-57e430af9b5b)

Attempted: shotcut

Partial log (click to expand)
```
[ 40%] Linking CXX executable ../../../bin/testair
[ 40%] Built target testb3
[ 40%] Built target testair
[ 40%] Linking CXX executable ../../../bin/jsc
[ 40%] Built target jsc
Scanning dependencies of target WebCore
[ 40%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/svg/SVGAllInOne.cpp.o
building of '/nix/store/cmhca5b17ycaihg9awzd5qkshsn3qwgr-qtwebkit-5.212-alpha-01-26-2018.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/hkw5npyydby0s13y5yjfkz85c3yavgwg-shotcut-18.08.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hkw5npyydby0s13y5yjfkz85c3yavgwg-shotcut-18.08.drv' failed
```

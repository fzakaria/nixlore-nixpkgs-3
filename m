From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtaudio: 4.1.2 -> 5.0.0
Date: Thu, 01 Mar 2018 14:51:27 +0000
Message-ID: <36005.c369615786@nixpkgs.nixlore.dev>
In-Reply-To: <36005@nixpkgs.nixlore.dev>
References: <36005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36005#issuecomment-369615786
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36005&attempt_id=27cc28d6-4fb5-4a9c-b678-1a8eb5d28085)

Partial log (click to expand)
```
[ 95%] Building CXX object DSP/extensions/FunctionLib/CMakeFiles/FunctionLib.dir/tests/TTSineEaseOutFunction.test.cpp.o
[ 95%] Building CXX object DSP/extensions/FunctionLib/CMakeFiles/FunctionLib.dir/tests/TTCircularEaseInFunction.test.cpp.o
[ 95%] Linking CXX shared library FilterLib.ttso
[ 95%] Built target FilterLib
[ 95%] Linking CXX shared library FunctionLib.ttso
[ 95%] Built target FunctionLib
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/2s8j4f8kqfnwapl0njrm0gw54bhz4zm2-JamomaCore-1.0-beta.1.drv' failed with exit code 2
cannot build derivation '/nix/store/g60pgaamdqfx03dhgcn2pxm6q2fhqvyn-i-score-1.0.0-b31.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/g60pgaamdqfx03dhgcn2pxm6q2fhqvyn-i-score-1.0.0-b31.drv' failed
```

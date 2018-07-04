From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ispc: llvm_4 -> llvm_6, fix luxcorerender
Date: Wed, 04 Jul 2018 07:27:04 +0000
Message-ID: <42977.c402388961@nixpkgs.nixlore.dev>
In-Reply-To: <42977@nixpkgs.nixlore.dev>
References: <42977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42977#issuecomment-402388961
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42977&attempt_id=f343816f-98fc-4217-a3bb-44d049761fc2)

Attempted: ispc, llvm_6, luxcorerender

Partial log (click to expand)
```
[ 22%] Building CXX object Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/runtime/JSCallee.cpp.o
[14789/16857] CXX obj/third_party/WebKit/Source/platform/platform/platform_jumbo_14.o
[ 22%] Building CXX object Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/runtime/JSCell.cpp.o
[14790/16857] CXX obj/third_party/WebKit/Source/platform/platform/platform_jumbo_52.o
[14791/16857] CXX obj/third_party/WebKit/Source/platform/platform/platform_jumbo_39.o
building of '/nix/store/ha19qzqrszy8z4gkms4j594d2ynpwwyq-qtwebengine-5.11.0.drv' timed out after 4000 seconds
building of '/nix/store/wips8wfn1j9wj03683rhqqkl3jwjmccq-qtwebkit-5.212-alpha-01-26-2018.drv' timed out after 4000 seconds
cannot build derivation '/nix/store/qvyyph74p35h2nmk5alm8qkpn35bvg92-qt-full-5.11.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ji5yw578b2f4i5wd1lha8fk8lv6n899l-luxcorerender-2.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ji5yw578b2f4i5wd1lha8fk8lv6n899l-luxcorerender-2.0.drv' failed
```

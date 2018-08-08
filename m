From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librealsense: 2.13.0 -> 2.14.1
Date: Wed, 08 Aug 2018 21:06:16 +0000
Message-ID: <44755.c411552314@nixpkgs.nixlore.dev>
In-Reply-To: <44755@nixpkgs.nixlore.dev>
References: <44755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44755#issuecomment-411552314
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44755&attempt_id=dec2e88a-5e7e-4c15-ad0c-b35b140906ac)

Attempted: librealsense

Partial log (click to expand)
```
-- Installing: /nix/store/skwmrnql1phc8kb346r0px4f5pn0xmnr-librealsense-2.14.1/lib/cmake/realsense2/realsense2Config.cmake
-- Installing: /nix/store/skwmrnql1phc8kb346r0px4f5pn0xmnr-librealsense-2.14.1/lib/cmake/realsense2/realsense2ConfigVersion.cmake
-- Installing: /nix/store/skwmrnql1phc8kb346r0px4f5pn0xmnr-librealsense-2.14.1/lib/pkgconfig/realsense2.pc
-- Installing: /nix/store/skwmrnql1phc8kb346r0px4f5pn0xmnr-librealsense-2.14.1/lib/librealsense-file.a
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/skwmrnql1phc8kb346r0px4f5pn0xmnr-librealsense-2.14.1/lib
patching script interpreter paths in /nix/store/skwmrnql1phc8kb346r0px4f5pn0xmnr-librealsense-2.14.1
/nix/store/skwmrnql1phc8kb346r0px4f5pn0xmnr-librealsense-2.14.1/lib/librealsense2.2.14.1.dylib: fixing dylib
/nix/store/skwmrnql1phc8kb346r0px4f5pn0xmnr-librealsense-2.14.1
```

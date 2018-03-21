From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xcbproto: 1.12 -> 1.13
Date: Wed, 21 Mar 2018 12:33:39 +0000
Message-ID: <37557.c374921420@nixpkgs.nixlore.dev>
In-Reply-To: <37557@nixpkgs.nixlore.dev>
References: <37557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37557#issuecomment-374921420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37557&attempt_id=9f6f8234-b02e-4592-a529-2c4748189eb7)

Attempted: xorg.xcbproto

Partial log (click to expand)
```
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/mkdir -p '/nix/store/zfgpx8yp7r5qaaf2ykq6a0clsvwvfml1-xcb-proto-1.13/lib/pkgconfig'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 xcb-proto.pc '/nix/store/zfgpx8yp7r5qaaf2ykq6a0clsvwvfml1-xcb-proto-1.13/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-xcb-proto-1.13.drv-0/xcb-proto-1.13'
make[1]: Leaving directory '/private/tmp/nix-build-xcb-proto-1.13.drv-0/xcb-proto-1.13'
propagating requisites
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zfgpx8yp7r5qaaf2ykq6a0clsvwvfml1-xcb-proto-1.13/lib
patching script interpreter paths in /nix/store/zfgpx8yp7r5qaaf2ykq6a0clsvwvfml1-xcb-proto-1.13
/nix/store/zfgpx8yp7r5qaaf2ykq6a0clsvwvfml1-xcb-proto-1.13
```

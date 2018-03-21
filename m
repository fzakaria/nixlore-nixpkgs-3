From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkeyboard_config: 2.22 -> 2.23.1
Date: Wed, 21 Mar 2018 16:05:03 +0000
Message-ID: <37578.c374995471@nixpkgs.nixlore.dev>
In-Reply-To: <37578@nixpkgs.nixlore.dev>
References: <37578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37578#issuecomment-374995471
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37578&attempt_id=2f7ab1aa-8040-43c6-b850-366e675ff49f)

Attempted: xkeyboard_config

Partial log (click to expand)
```
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/mkdir -p '/nix/store/8s06sxcz2n8x6098a8d1mkiimv0vrqvb-xkeyboard-config-2.23.1/share/pkgconfig'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 xkeyboard-config.pc '/nix/store/8s06sxcz2n8x6098a8d1mkiimv0vrqvb-xkeyboard-config-2.23.1/share/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-xkeyboard-config-2.23.1.drv-0/xkeyboard-config-2.23.1'
/nix/store/8s06sxcz2n8x6098a8d1mkiimv0vrqvb-xkeyboard-config-2.23.1
make[1]: Leaving directory '/private/tmp/nix-build-xkeyboard-config-2.23.1.drv-0/xkeyboard-config-2.23.1'
propagating requisites
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8s06sxcz2n8x6098a8d1mkiimv0vrqvb-xkeyboard-config-2.23.1/lib
patching script interpreter paths in /nix/store/8s06sxcz2n8x6098a8d1mkiimv0vrqvb-xkeyboard-config-2.23.1
```

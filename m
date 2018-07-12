From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geojson: 2.3.0 -> 2.4.0
Date: Thu, 12 Jul 2018 07:11:58 +0000
Message-ID: <43389.c404412629@nixpkgs.nixlore.dev>
In-Reply-To: <43389@nixpkgs.nixlore.dev>
References: <43389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43389#issuecomment-404412629
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43389&attempt_id=f66169e7-2c9c-402b-8d8e-b10060ac8d80)

Attempted: python27Packages.geojson, python36Packages.geojson

Partial log (click to expand)
```
Successfully installed geojson-2.4.0
/build
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4zdpixkj277864cdv2r00dcxif4flkjp-python3.6-geojson-2.4.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4zdpixkj277864cdv2r00dcxif4flkjp-python3.6-geojson-2.4.0/lib
patching script interpreter paths in /nix/store/4zdpixkj277864cdv2r00dcxif4flkjp-python3.6-geojson-2.4.0
checking for references to /build in /nix/store/4zdpixkj277864cdv2r00dcxif4flkjp-python3.6-geojson-2.4.0...
/nix/store/myafp98aaz22444jin2d7lvs3plsgv2r-python2.7-geojson-2.4.0
/nix/store/4zdpixkj277864cdv2r00dcxif4flkjp-python3.6-geojson-2.4.0
```

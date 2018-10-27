From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libupnp: enable split outputs
Date: Sat, 27 Oct 2018 17:28:08 +0000
Message-ID: <49291.c433639605@nixpkgs.nixlore.dev>
In-Reply-To: <49291@nixpkgs.nixlore.dev>
References: <49291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49291#issuecomment-433639605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49291&attempt_id=4b48cc00-c70f-4314-ba81-0c46725356c5)

Attempted: libupnp

Partial log (click to expand)
```
post-installation fixup
Moving /nix/store/gziva1zp19ysljc71dprizrfjf7s4v39-libupnp-1.8.4/lib/pkgconfig to /nix/store/0as7y1zqgsals3nlgmfldavdqiyq1n26-libupnp-1.8.4-dev/lib/pkgconfig
rmdir: failed to remove '/nix/store/gziva1zp19ysljc71dprizrfjf7s4v39-libupnp-1.8.4/lib': Directory not empty
Patching '/nix/store/0as7y1zqgsals3nlgmfldavdqiyq1n26-libupnp-1.8.4-dev/lib/pkgconfig/libupnp.pc' includedir to output /nix/store/0as7y1zqgsals3nlgmfldavdqiyq1n26-libupnp-1.8.4-dev
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0as7y1zqgsals3nlgmfldavdqiyq1n26-libupnp-1.8.4-dev/lib
patching script interpreter paths in /nix/store/0as7y1zqgsals3nlgmfldavdqiyq1n26-libupnp-1.8.4-dev
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gziva1zp19ysljc71dprizrfjf7s4v39-libupnp-1.8.4/lib
patching script interpreter paths in /nix/store/gziva1zp19ysljc71dprizrfjf7s4v39-libupnp-1.8.4
```

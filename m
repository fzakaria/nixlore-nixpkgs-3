From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsixel: 1.8.1 -> 1.8.2
Date: Wed, 08 Aug 2018 21:08:33 +0000
Message-ID: <44758.c411552932@nixpkgs.nixlore.dev>
In-Reply-To: <44758@nixpkgs.nixlore.dev>
References: <44758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44758#issuecomment-411552932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44758&attempt_id=d4bd5f62-6c6b-4e6e-94c6-81c82306083d)

Attempted: libsixel

Partial log (click to expand)
```
 /nix/store/gv40kn2pfzwmqzwlinl18qr3464xs83m-coreutils-8.29/bin/install -c -m 644 libsixel.pc '/nix/store/z4s3cf9wmf5cbga45r5qwbnxj74ky9bi-libsixel-1.8.2/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-libsixel-1.8.2.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-libsixel-1.8.2.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/z4s3cf9wmf5cbga45r5qwbnxj74ky9bi-libsixel-1.8.2/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/z4s3cf9wmf5cbga45r5qwbnxj74ky9bi-libsixel-1.8.2/lib  /nix/store/z4s3cf9wmf5cbga45r5qwbnxj74ky9bi-libsixel-1.8.2/bin
patching script interpreter paths in /nix/store/z4s3cf9wmf5cbga45r5qwbnxj74ky9bi-libsixel-1.8.2
/nix/store/z4s3cf9wmf5cbga45r5qwbnxj74ky9bi-libsixel-1.8.2/bin/libsixel-config: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/z4s3cf9wmf5cbga45r5qwbnxj74ky9bi-libsixel-1.8.2
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wyrd: fix build
Date: Wed, 07 Mar 2018 17:49:32 +0000
Message-ID: <36433.c371223178@nixpkgs.nixlore.dev>
In-Reply-To: <36433@nixpkgs.nixlore.dev>
References: <36433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36433#issuecomment-371223178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36433&attempt_id=e0cbf8b3-8ef8-4985-9bd0-b5b7c4a3b3c4)

Partial log (click to expand)
```
mv //nix/store/p09hvpvlq7k6mwpkwc0km9k7dppmansd-wyrd-1.4.6/bin/wyrd.opt //nix/store/p09hvpvlq7k6mwpkwc0km9k7dppmansd-wyrd-1.4.6/bin/wyrd
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p09hvpvlq7k6mwpkwc0km9k7dppmansd-wyrd-1.4.6
shrinking /nix/store/p09hvpvlq7k6mwpkwc0km9k7dppmansd-wyrd-1.4.6/bin/wyrd
gzipping man pages under /nix/store/p09hvpvlq7k6mwpkwc0km9k7dppmansd-wyrd-1.4.6/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p09hvpvlq7k6mwpkwc0km9k7dppmansd-wyrd-1.4.6/bin
patching script interpreter paths in /nix/store/p09hvpvlq7k6mwpkwc0km9k7dppmansd-wyrd-1.4.6
checking for references to /build in /nix/store/p09hvpvlq7k6mwpkwc0km9k7dppmansd-wyrd-1.4.6...
/nix/store/p09hvpvlq7k6mwpkwc0km9k7dppmansd-wyrd-1.4.6
```

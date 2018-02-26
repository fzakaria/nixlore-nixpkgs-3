From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boolstuff: 0.1.15 -> 0.1.16
Date: Mon, 26 Feb 2018 01:48:20 +0000
Message-ID: <35565.c368367650@nixpkgs.nixlore.dev>
In-Reply-To: <35565@nixpkgs.nixlore.dev>
References: <35565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35565#issuecomment-368367650
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35565&attempt_id=4b5cf444-8afc-4584-b51c-585d6bfb25ec)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k3si492q128lg5b2yhfg2qqxsgi8dmhi-boolstuff-0.1.16
shrinking /nix/store/k3si492q128lg5b2yhfg2qqxsgi8dmhi-boolstuff-0.1.16/bin/booldnf
shrinking /nix/store/k3si492q128lg5b2yhfg2qqxsgi8dmhi-boolstuff-0.1.16/lib/libboolstuff-0.1.so.0.0.0
gzipping man pages under /nix/store/k3si492q128lg5b2yhfg2qqxsgi8dmhi-boolstuff-0.1.16/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k3si492q128lg5b2yhfg2qqxsgi8dmhi-boolstuff-0.1.16/lib  /nix/store/k3si492q128lg5b2yhfg2qqxsgi8dmhi-boolstuff-0.1.16/bin
patching script interpreter paths in /nix/store/k3si492q128lg5b2yhfg2qqxsgi8dmhi-boolstuff-0.1.16
checking for references to /build in /nix/store/k3si492q128lg5b2yhfg2qqxsgi8dmhi-boolstuff-0.1.16...
/nix/store/k3si492q128lg5b2yhfg2qqxsgi8dmhi-boolstuff-0.1.16
```

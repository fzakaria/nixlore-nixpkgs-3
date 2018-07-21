From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Mingw fixes
Date: Sat, 21 Jul 2018 15:43:11 +0000
Message-ID: <43890.c406804951@nixpkgs.nixlore.dev>
In-Reply-To: <43890@nixpkgs.nixlore.dev>
References: <43890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43890#issuecomment-406804951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43890&attempt_id=c8958176-91bc-40ad-8f49-8eb92258c988)

Attempted: tests.cross.mingw32, tests.cross.mingwW64, pkgsCross.mingw32.openssl, pkgsCross.mingwW64.openssl, pkgsCross.mingw32.libxslt, pkgsCross.mingwW64.libxslt, pkgsCross.mingw32.ncurses, pkgsCross.mingwW64.ncurses, pkgsCross.mingw32.gettext, pkgsCross.mingwW64.gettext

Partial log (click to expand)
```
/nix/store/40x82ffad1nsbgcmg30yf3qz9qppz94z-file-5.33/share/man/man1/file.1.gz:                           gzip compressed data, from Unix, original size 21613
/nix/store/95aj70d0xhsicmv0w9fmgkdqi1r37n08-dejavu-fonts-2.37/share/fonts/truetype/DejaVuMathTeXGyre.ttf: TrueType Font data, 15 tables, 1st "GPOS", 24 names, Macintosh
building '/nix/store/s5fr65qjwgfjs632i1md77n195jx26fd-test-file-5.33-winlinks-x86_64-pc-mingw32.drv'...
wine: created the configuration directory '/build/.wine'
wine: configuration in '/build/.wine' has been updated.
file-5.33-winlinks test passed
both produced output:
/nix/store/40x82ffad1nsbgcmg30yf3qz9qppz94z-file-5.33/share/man/man1/file.1.gz:                           gzip compressed data, from Unix, original size 21613
/nix/store/95aj70d0xhsicmv0w9fmgkdqi1r37n08-dejavu-fonts-2.37/share/fonts/truetype/DejaVuMathTeXGyre.ttf: TrueType Font data, 15 tables, 1st "GPOS", 24 names, Macintosh
error: build of '/nix/store/gn96jq5syf1ar8v4f76shh1zsndfj6ac-gettext-0.19.8.1-x86_64-pc-mingw32.drv' failed
```

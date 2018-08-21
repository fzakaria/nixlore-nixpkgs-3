From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] singular: 4.1.1p2 -> 4.1.1p3
Date: Tue, 21 Aug 2018 20:17:39 +0000
Message-ID: <45439.c414807576@nixpkgs.nixlore.dev>
In-Reply-To: <45439@nixpkgs.nixlore.dev>
References: <45439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45439#issuecomment-414807576
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45439&attempt_id=9ec03a8c-576f-49ab-a7a6-df7d146ddd44)

Attempted: singular

Partial log (click to expand)
```
mktexfmt: mktexfmt is using the following fmtutil.cnf file for writing changes:
mktexfmt:   /homeless-shelter/.texlive2017/texmf-config/web2c/fmtutil.cnf
/nix/store/90b59sc9hdlsflynd0pp7lw8i0hm08sb-texlive-combined-small-2017/bin/mktexfmt: mkdir(/homeless-shelter/) failed, goodbye: Permission denied
I can't find the format file `pdflatex.fmt'!
make[1]: *** [Makefile:525: cddlibman.pdf] Error 1
make[1]: Leaving directory '/build/source/doc'
make: *** [Makefile:445: all-recursive] Error 1
builder for '/nix/store/scczh7y1sc691i1zsfijwwa3fpa35yns-cddlib-0.94j.drv' failed with exit code 2
cannot build derivation '/nix/store/j4ikgjxq3j01g5jnj77hkiyhpf5bwyxp-singular-4.1.1p3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/j4ikgjxq3j01g5jnj77hkiyhpf5bwyxp-singular-4.1.1p3.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] singular: 4.1.1p2 -> 4.1.1p3
Date: Tue, 21 Aug 2018 20:18:30 +0000
Message-ID: <45439.c414807831@nixpkgs.nixlore.dev>
In-Reply-To: <45439@nixpkgs.nixlore.dev>
References: <45439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45439#issuecomment-414807831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45439&attempt_id=66ddfc5a-455f-4e81-bccf-0a774de7b288)

Attempted: singular

Partial log (click to expand)
```
mktexfmt: mktexfmt is using the following fmtutil.cnf file for writing changes:
mktexfmt:   /homeless-shelter/.texlive2017/texmf-config/web2c/fmtutil.cnf
/nix/store/1phb2n8pfxf4adl21f178x5anr0j6gp4-texlive-combined-small-2017/bin/mktexfmt: mkdir(/homeless-shelter/) failed, goodbye: Permission denied
I can't find the format file `pdflatex.fmt'!
make[1]: *** [Makefile:525: cddlibman.pdf] Error 1
make[1]: Leaving directory '/build/source/doc'
make: *** [Makefile:445: all-recursive] Error 1
builder for '/nix/store/h8dlk92xlfviqnn1csh59dma1fvcjxcc-cddlib-0.94j.drv' failed with exit code 2
cannot build derivation '/nix/store/syzc1lxj7n0k913qw8ikp49wbifamzx8-singular-4.1.1p3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/syzc1lxj7n0k913qw8ikp49wbifamzx8-singular-4.1.1p3.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabextract: 1.7 -> 1.9
Date: Sat, 10 Nov 2018 17:42:09 +0000
Message-ID: <50197.c437601841@nixpkgs.nixlore.dev>
In-Reply-To: <50197@nixpkgs.nixlore.dev>
References: <50197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50197#issuecomment-437601841
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50197&attempt_id=4b6b66f6-0ecc-400a-9362-f56d1d464602)

Attempted: cabextract

Partial log (click to expand)
```
make[1]: Leaving directory '/build/cabextract-1.9'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x7ncj81j9x7cbrjz1w1zwf33lawsln97-cabextract-1.9
shrinking /nix/store/x7ncj81j9x7cbrjz1w1zwf33lawsln97-cabextract-1.9/bin/cabextract
gzipping man pages under /nix/store/x7ncj81j9x7cbrjz1w1zwf33lawsln97-cabextract-1.9/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x7ncj81j9x7cbrjz1w1zwf33lawsln97-cabextract-1.9/bin
patching script interpreter paths in /nix/store/x7ncj81j9x7cbrjz1w1zwf33lawsln97-cabextract-1.9
checking for references to /build in /nix/store/x7ncj81j9x7cbrjz1w1zwf33lawsln97-cabextract-1.9...
/nix/store/x7ncj81j9x7cbrjz1w1zwf33lawsln97-cabextract-1.9
```

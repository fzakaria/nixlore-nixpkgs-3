From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcftools: 1.8 -> 1.9
Date: Sun, 22 Jul 2018 03:45:01 +0000
Message-ID: <43950.c406838904@nixpkgs.nixlore.dev>
In-Reply-To: <43950@nixpkgs.nixlore.dev>
References: <43950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43950#issuecomment-406838904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43950&attempt_id=714f71bf-3217-4c5d-a532-4af8037d2928)

Attempted: bcftools

Partial log (click to expand)
```
mkdir -p -m 755 /nix/store/1lzihqrzp98y25dm8pqzxabr7s4f9mbf-bcftools-1.9/bin /nix/store/1lzihqrzp98y25dm8pqzxabr7s4f9mbf-bcftools-1.9/share/man/man1 /nix/store/1lzihqrzp98y25dm8pqzxabr7s4f9mbf-bcftools-1.9/libexec/bcftools
install -p bcftools /nix/store/1lzihqrzp98y25dm8pqzxabr7s4f9mbf-bcftools-1.9/bin
install -p misc/color-chrs.pl misc/guess-ploidy.py misc/plot-vcfstats misc/plot-roh.py misc/run-roh.pl misc/vcfutils.pl /nix/store/1lzihqrzp98y25dm8pqzxabr7s4f9mbf-bcftools-1.9/bin
install -p -m 644 doc/bcftools.1 /nix/store/1lzihqrzp98y25dm8pqzxabr7s4f9mbf-bcftools-1.9/share/man/man1
install -p plugins/*.so /nix/store/1lzihqrzp98y25dm8pqzxabr7s4f9mbf-bcftools-1.9/libexec/bcftools
post-installation fixup
gzipping man pages under /nix/store/1lzihqrzp98y25dm8pqzxabr7s4f9mbf-bcftools-1.9/share/man/
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1lzihqrzp98y25dm8pqzxabr7s4f9mbf-bcftools-1.9/libexec  /nix/store/1lzihqrzp98y25dm8pqzxabr7s4f9mbf-bcftools-1.9/bin
patching script interpreter paths in /nix/store/1lzihqrzp98y25dm8pqzxabr7s4f9mbf-bcftools-1.9
```

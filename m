From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcftools: 1.7 -> 1.8
Date: Sun, 08 Apr 2018 04:33:24 +0000
Message-ID: <38595.c379519532@nixpkgs.nixlore.dev>
In-Reply-To: <38595@nixpkgs.nixlore.dev>
References: <38595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38595#issuecomment-379519532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38595&attempt_id=b4807cc3-f7e3-4852-a52e-15e80691bce6)

Attempted: bcftools

Partial log (click to expand)
```
shrinking /nix/store/5nqh165r343n7954gm49wbsdwf9iic3l-bcftools-1.8/libexec/bcftools/fill-AN-AC.so
shrinking /nix/store/5nqh165r343n7954gm49wbsdwf9iic3l-bcftools-1.8/libexec/bcftools/fixref.so
shrinking /nix/store/5nqh165r343n7954gm49wbsdwf9iic3l-bcftools-1.8/libexec/bcftools/prune.so
shrinking /nix/store/5nqh165r343n7954gm49wbsdwf9iic3l-bcftools-1.8/libexec/bcftools/af-dist.so
shrinking /nix/store/5nqh165r343n7954gm49wbsdwf9iic3l-bcftools-1.8/bin/bcftools
gzipping man pages under /nix/store/5nqh165r343n7954gm49wbsdwf9iic3l-bcftools-1.8/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5nqh165r343n7954gm49wbsdwf9iic3l-bcftools-1.8/libexec  /nix/store/5nqh165r343n7954gm49wbsdwf9iic3l-bcftools-1.8/bin
patching script interpreter paths in /nix/store/5nqh165r343n7954gm49wbsdwf9iic3l-bcftools-1.8
checking for references to /tmp/nix-build-bcftools-1.8.drv-0 in /nix/store/5nqh165r343n7954gm49wbsdwf9iic3l-bcftools-1.8...
```

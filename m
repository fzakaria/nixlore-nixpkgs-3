From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcftools: 1.6 -> 1.7
Date: Sun, 25 Feb 2018 17:06:35 +0000
Message-ID: <35555.c368325742@nixpkgs.nixlore.dev>
In-Reply-To: <35555@nixpkgs.nixlore.dev>
References: <35555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35555#issuecomment-368325742
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35555&attempt_id=64f0c257-9e78-4906-af24-d03bb3d7cbac)

Partial log (click to expand)
```
mkdir -p -m 755 /nix/store/z34s24alf4asm65yps64788fi5hjl9xg-bcftools-1.7/bin /nix/store/z34s24alf4asm65yps64788fi5hjl9xg-bcftools-1.7/share/man/man1 /nix/store/z34s24alf4asm65yps64788fi5hjl9xg-bcftools-1.7/libexec/bcftools
install -p bcftools /nix/store/z34s24alf4asm65yps64788fi5hjl9xg-bcftools-1.7/bin
install -p misc/color-chrs.pl misc/guess-ploidy.py misc/plot-vcfstats misc/plot-roh.py misc/run-roh.pl misc/vcfutils.pl /nix/store/z34s24alf4asm65yps64788fi5hjl9xg-bcftools-1.7/bin
install -p -m 644 doc/bcftools.1 /nix/store/z34s24alf4asm65yps64788fi5hjl9xg-bcftools-1.7/share/man/man1
install -p plugins/*.so /nix/store/z34s24alf4asm65yps64788fi5hjl9xg-bcftools-1.7/libexec/bcftools
post-installation fixup
gzipping man pages under /nix/store/z34s24alf4asm65yps64788fi5hjl9xg-bcftools-1.7/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/z34s24alf4asm65yps64788fi5hjl9xg-bcftools-1.7/libexec  /nix/store/z34s24alf4asm65yps64788fi5hjl9xg-bcftools-1.7/bin
patching script interpreter paths in /nix/store/z34s24alf4asm65yps64788fi5hjl9xg-bcftools-1.7
```

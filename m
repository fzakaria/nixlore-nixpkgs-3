From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcftools: 1.7 -> 1.8
Date: Sun, 08 Apr 2018 04:33:35 +0000
Message-ID: <38595.c379519539@nixpkgs.nixlore.dev>
In-Reply-To: <38595@nixpkgs.nixlore.dev>
References: <38595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38595#issuecomment-379519539
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38595&attempt_id=d35d4030-1aaf-4778-a91b-4e9e74ec74de)

Attempted: bcftools

Partial log (click to expand)
```
mkdir -p -m 755 /nix/store/0jhg382pkllah59hccvk9b2ym08107cw-bcftools-1.8/bin /nix/store/0jhg382pkllah59hccvk9b2ym08107cw-bcftools-1.8/share/man/man1 /nix/store/0jhg382pkllah59hccvk9b2ym08107cw-bcftools-1.8/libexec/bcftools
install -p bcftools /nix/store/0jhg382pkllah59hccvk9b2ym08107cw-bcftools-1.8/bin
install -p misc/color-chrs.pl misc/guess-ploidy.py misc/plot-vcfstats misc/plot-roh.py misc/run-roh.pl misc/vcfutils.pl /nix/store/0jhg382pkllah59hccvk9b2ym08107cw-bcftools-1.8/bin
install -p -m 644 doc/bcftools.1 /nix/store/0jhg382pkllah59hccvk9b2ym08107cw-bcftools-1.8/share/man/man1
install -p plugins/*.so /nix/store/0jhg382pkllah59hccvk9b2ym08107cw-bcftools-1.8/libexec/bcftools
post-installation fixup
gzipping man pages under /nix/store/0jhg382pkllah59hccvk9b2ym08107cw-bcftools-1.8/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0jhg382pkllah59hccvk9b2ym08107cw-bcftools-1.8/libexec  /nix/store/0jhg382pkllah59hccvk9b2ym08107cw-bcftools-1.8/bin
patching script interpreter paths in /nix/store/0jhg382pkllah59hccvk9b2ym08107cw-bcftools-1.8
```

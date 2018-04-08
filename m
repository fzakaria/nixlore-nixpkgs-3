From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcftools: 1.7 -> 1.8
Date: Sun, 08 Apr 2018 08:49:35 +0000
Message-ID: <38595.c379532666@nixpkgs.nixlore.dev>
In-Reply-To: <38595@nixpkgs.nixlore.dev>
References: <38595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38595#issuecomment-379532666
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38595&attempt_id=a395b6fe-8eba-4254-8e51-c43174807706)

Attempted: bcftools

Partial log (click to expand)
```
shrinking /nix/store/gg8zq37ry1h1r8bzvyiz9b0g0prsjfnb-bcftools-1.8/libexec/bcftools/fill-AN-AC.so
shrinking /nix/store/gg8zq37ry1h1r8bzvyiz9b0g0prsjfnb-bcftools-1.8/libexec/bcftools/fixref.so
shrinking /nix/store/gg8zq37ry1h1r8bzvyiz9b0g0prsjfnb-bcftools-1.8/libexec/bcftools/prune.so
shrinking /nix/store/gg8zq37ry1h1r8bzvyiz9b0g0prsjfnb-bcftools-1.8/libexec/bcftools/af-dist.so
shrinking /nix/store/gg8zq37ry1h1r8bzvyiz9b0g0prsjfnb-bcftools-1.8/bin/bcftools
gzipping man pages under /nix/store/gg8zq37ry1h1r8bzvyiz9b0g0prsjfnb-bcftools-1.8/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gg8zq37ry1h1r8bzvyiz9b0g0prsjfnb-bcftools-1.8/libexec  /nix/store/gg8zq37ry1h1r8bzvyiz9b0g0prsjfnb-bcftools-1.8/bin
patching script interpreter paths in /nix/store/gg8zq37ry1h1r8bzvyiz9b0g0prsjfnb-bcftools-1.8
checking for references to /tmp/nix-build-bcftools-1.8.drv-0 in /nix/store/gg8zq37ry1h1r8bzvyiz9b0g0prsjfnb-bcftools-1.8...
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Tue, 28 Aug 2018 16:19:23 +0000
Message-ID: <45432.c416649183@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-416649183
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45432&attempt_id=04c97a14-1bca-4fc7-99b1-382bfa4e745d)

Attempted: texlive.bin.core, texlive.bin.core-big

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/5wky8i2fdp0yy52k0zhp59pj1aqpzv1b-texlive-core-big.bin-2018-luatex
checking for references to /build in /nix/store/5wky8i2fdp0yy52k0zhp59pj1aqpzv1b-texlive-core-big.bin-2018-luatex...
shrinking RPATHs of ELF executables and libraries in /nix/store/jj3in3z6ycyy136b371915a6x16az4z9-texlive-core-big.bin-2018-xetex
shrinking /nix/store/jj3in3z6ycyy136b371915a6x16az4z9-texlive-core-big.bin-2018-xetex/bin/xetex
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jj3in3z6ycyy136b371915a6x16az4z9-texlive-core-big.bin-2018-xetex/bin
patching script interpreter paths in /nix/store/jj3in3z6ycyy136b371915a6x16az4z9-texlive-core-big.bin-2018-xetex
checking for references to /build in /nix/store/jj3in3z6ycyy136b371915a6x16az4z9-texlive-core-big.bin-2018-xetex...
/nix/store/vvc4dl9vnkf770rqy2010rc9kbdczvg0-texlive-bin-2018
/nix/store/ifb5w9ha5v6xqngi1rv1zjx1cxqw5d0h-texlive-core-big.bin-2018
```

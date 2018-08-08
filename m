From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttfautohint: 1.8.1 -> 1.8.2
Date: Wed, 08 Aug 2018 21:19:30 +0000
Message-ID: <44682.c411556064@nixpkgs.nixlore.dev>
In-Reply-To: <44682@nixpkgs.nixlore.dev>
References: <44682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44682#issuecomment-411556064
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44682&attempt_id=84bb4d96-e8e9-4ebc-ba10-e5dba24d7a97)

Attempted: ttfautohint-nox

The following builds were skipped because they don't evaluate on aarch64-linux: iosevka

Partial log (click to expand)
```
make[1]: Leaving directory '/build/ttfautohint-1.8.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vmnvjds8jlh39cgx48bh27spi5f8vdpg-ttfautohint-1.8.2
shrinking /nix/store/vmnvjds8jlh39cgx48bh27spi5f8vdpg-ttfautohint-1.8.2/bin/ttfautohint
shrinking /nix/store/vmnvjds8jlh39cgx48bh27spi5f8vdpg-ttfautohint-1.8.2/lib/libttfautohint.so.1.0.1
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vmnvjds8jlh39cgx48bh27spi5f8vdpg-ttfautohint-1.8.2/lib  /nix/store/vmnvjds8jlh39cgx48bh27spi5f8vdpg-ttfautohint-1.8.2/bin
patching script interpreter paths in /nix/store/vmnvjds8jlh39cgx48bh27spi5f8vdpg-ttfautohint-1.8.2
checking for references to /build in /nix/store/vmnvjds8jlh39cgx48bh27spi5f8vdpg-ttfautohint-1.8.2...
/nix/store/vmnvjds8jlh39cgx48bh27spi5f8vdpg-ttfautohint-1.8.2
```

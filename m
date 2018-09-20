From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.7.3 -> 1.8.0
Date: Thu, 20 Sep 2018 09:02:33 +0000
Message-ID: <46938.c423102595@nixpkgs.nixlore.dev>
In-Reply-To: <46938@nixpkgs.nixlore.dev>
References: <46938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46938#issuecomment-423102595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46938&attempt_id=c9b66eb3-42c4-4219-b057-3a7ab3df3ce4)

Attempted: unbound

Partial log (click to expand)
```
strip is /nix/store/hbmjbqjmsscaz9mdfm32jrcxasxfihnv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pdv8a3jhmj2k2rg8jmm6zib2d06dpw5z-unbound-1.8.0-lib/lib
patching script interpreter paths in /nix/store/pdv8a3jhmj2k2rg8jmm6zib2d06dpw5z-unbound-1.8.0-lib
checking for references to /build in /nix/store/pdv8a3jhmj2k2rg8jmm6zib2d06dpw5z-unbound-1.8.0-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/0cdvdmq3b0i2rcxfzliczdc1y5zwj9zs-unbound-1.8.0-man
gzipping man pages under /nix/store/0cdvdmq3b0i2rcxfzliczdc1y5zwj9zs-unbound-1.8.0-man/share/man/
strip is /nix/store/hbmjbqjmsscaz9mdfm32jrcxasxfihnv-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0cdvdmq3b0i2rcxfzliczdc1y5zwj9zs-unbound-1.8.0-man
checking for references to /build in /nix/store/0cdvdmq3b0i2rcxfzliczdc1y5zwj9zs-unbound-1.8.0-man...
/nix/store/wifklgjrh5s9alx72hlizqpimi33yq22-unbound-1.8.0
```

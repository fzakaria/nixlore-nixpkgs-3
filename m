From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.09] powerdns: 4.1.4 -> 4.1.5 / pdns-recursor: 4.1.3 -> 4.1.7
Date: Sat, 10 Nov 2018 18:45:16 +0000
Message-ID: <50200.c437608675@nixpkgs.nixlore.dev>
In-Reply-To: <50200@nixpkgs.nixlore.dev>
References: <50200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50200#issuecomment-437608675
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50200&attempt_id=ada13e79-85de-473f-b33e-773e90390a13)

Attempted: pdns-recursor, powerdns

Partial log (click to expand)
```
shrinking /nix/store/lc2napd5vdy7vvjx5sgywhwz3ccpzqbj-powerdns-4.1.5/bin/dnsscope
shrinking /nix/store/lc2napd5vdy7vvjx5sgywhwz3ccpzqbj-powerdns-4.1.5/sbin/pdns_server
gzipping man pages under /nix/store/lc2napd5vdy7vvjx5sgywhwz3ccpzqbj-powerdns-4.1.5/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lc2napd5vdy7vvjx5sgywhwz3ccpzqbj-powerdns-4.1.5/lib  /nix/store/lc2napd5vdy7vvjx5sgywhwz3ccpzqbj-powerdns-4.1.5/bin  /nix/store/lc2napd5vdy7vvjx5sgywhwz3ccpzqbj-powerdns-4.1.5/sbin
patching script interpreter paths in /nix/store/lc2napd5vdy7vvjx5sgywhwz3ccpzqbj-powerdns-4.1.5
checking for references to /build in /nix/store/lc2napd5vdy7vvjx5sgywhwz3ccpzqbj-powerdns-4.1.5...
moving /nix/store/lc2napd5vdy7vvjx5sgywhwz3ccpzqbj-powerdns-4.1.5/sbin/* to /nix/store/lc2napd5vdy7vvjx5sgywhwz3ccpzqbj-powerdns-4.1.5/bin
/nix/store/z9c38ajl3pwpzjhpswp89lh7wxkkl53d-pdns-recursor-4.1.7
/nix/store/lc2napd5vdy7vvjx5sgywhwz3ccpzqbj-powerdns-4.1.5
```

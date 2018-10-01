From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.piqi: 0.6.13 -> 0.6.14
Date: Mon, 01 Oct 2018 21:59:45 +0000
Message-ID: <47621.c426078406@nixpkgs.nixlore.dev>
In-Reply-To: <47621@nixpkgs.nixlore.dev>
References: <47621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47621#issuecomment-426078406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47621&attempt_id=484da815-3a71-4056-a4ab-7f4675bb2b7e)

Attempted: ocamlPackages.piqi

Partial log (click to expand)
```
make[1]: Leaving directory '/build/piqi-0.6.14/piqilib'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dsawywwqv0y808vg7nmsl40mmlcz85bj-piqi-0.6.14
shrinking /nix/store/dsawywwqv0y808vg7nmsl40mmlcz85bj-piqi-0.6.14/bin/piqi
gzipping man pages under /nix/store/dsawywwqv0y808vg7nmsl40mmlcz85bj-piqi-0.6.14/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dsawywwqv0y808vg7nmsl40mmlcz85bj-piqi-0.6.14/lib  /nix/store/dsawywwqv0y808vg7nmsl40mmlcz85bj-piqi-0.6.14/bin
patching script interpreter paths in /nix/store/dsawywwqv0y808vg7nmsl40mmlcz85bj-piqi-0.6.14
checking for references to /build in /nix/store/dsawywwqv0y808vg7nmsl40mmlcz85bj-piqi-0.6.14...
/nix/store/dsawywwqv0y808vg7nmsl40mmlcz85bj-piqi-0.6.14
```

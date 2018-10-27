From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl_2_8: 2.8.1 -> 2.8.2
Date: Sat, 27 Oct 2018 17:39:23 +0000
Message-ID: <49293.c433640498@nixpkgs.nixlore.dev>
In-Reply-To: <49293@nixpkgs.nixlore.dev>
References: <49293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49293#issuecomment-433640498
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49293&attempt_id=f581448c-4e7e-43f6-b532-67c9db8286bf)

Attempted: libressl_2_8

Partial log (click to expand)
```
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wvw00pqh39i27f7nj4lqy64hm20ffm8y-libressl-2.8.2/lib
patching script interpreter paths in /nix/store/wvw00pqh39i27f7nj4lqy64hm20ffm8y-libressl-2.8.2
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/8y0q2dfn43iall8y6r3vi5gs837in250-libressl-2.8.2-man
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
Moving /nix/store/m98k4kc6qapry8ib6915wd8c1kh2rryk-libressl-2.8.2-bin/bin/nc to /nix/store/g99zyfm4qplvxp9gz823c9p94dygsbk7-libressl-2.8.2-nc/bin/nc
rmdir: failed to remove '/nix/store/m98k4kc6qapry8ib6915wd8c1kh2rryk-libressl-2.8.2-bin/bin': Directory not empty
Moving /nix/store/8y0q2dfn43iall8y6r3vi5gs837in250-libressl-2.8.2-man/share/man/man1/nc.1 to /nix/store/g99zyfm4qplvxp9gz823c9p94dygsbk7-libressl-2.8.2-nc/share/man/man1/nc.1
rmdir: failed to remove '/nix/store/8y0q2dfn43iall8y6r3vi5gs837in250-libressl-2.8.2-man/share/man/man1': Directory not empty
```

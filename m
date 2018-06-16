From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update libressl
Date: Sat, 16 Jun 2018 00:26:18 +0000
Message-ID: <42081.c397772486@nixpkgs.nixlore.dev>
In-Reply-To: <42081@nixpkgs.nixlore.dev>
References: <42081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42081#issuecomment-397772486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42081&attempt_id=c2486f10-26d9-4dd5-a5d2-6e0a33717118)

Attempted: libressl_2_6, libressl_2_7

Partial log (click to expand)
```
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4rzmxn7q3ihccsqlg8qqizbpcsybbm1j-libressl-2.7.4/lib
patching script interpreter paths in /nix/store/4rzmxn7q3ihccsqlg8qqizbpcsybbm1j-libressl-2.7.4
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/yxpp0ak6af05rxx8l5mnbvdc03pw77ma-libressl-2.7.4-man
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
Moving /nix/store/m5x8ss2ip6y0k55cqds1pd8nflpc3k93-libressl-2.7.4-bin/bin/nc to /nix/store/xwj7b81i8raqbk2wkb32z1sl63klcj7c-libressl-2.7.4-nc/bin/nc
rmdir: failed to remove '/nix/store/m5x8ss2ip6y0k55cqds1pd8nflpc3k93-libressl-2.7.4-bin/bin': Directory not empty
Moving /nix/store/yxpp0ak6af05rxx8l5mnbvdc03pw77ma-libressl-2.7.4-man/share/man/man1/nc.1 to /nix/store/xwj7b81i8raqbk2wkb32z1sl63klcj7c-libressl-2.7.4-nc/share/man/man1/nc.1
rmdir: failed to remove '/nix/store/yxpp0ak6af05rxx8l5mnbvdc03pw77ma-libressl-2.7.4-man/share/man/man1': Directory not empty
```

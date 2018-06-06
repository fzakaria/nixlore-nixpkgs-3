From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipopt: 3.12.9 -> 3.12.10
Date: Wed, 06 Jun 2018 09:53:05 +0000
Message-ID: <41555.c395013183@nixpkgs.nixlore.dev>
In-Reply-To: <41555@nixpkgs.nixlore.dev>
References: <41555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41555#issuecomment-395013183
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41555&attempt_id=11331fe5-00f7-4de5-a12f-db4f11269353)

Attempted: ipopt

Partial log (click to expand)
```
make[2]: Leaving directory '/build/Ipopt-3.12.10'
make[1]: Leaving directory '/build/Ipopt-3.12.10'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7haiagg7h8d05llbvxbcxzvdk1ix2jja-ipopt-3.12.10
shrinking /nix/store/7haiagg7h8d05llbvxbcxzvdk1ix2jja-ipopt-3.12.10/lib/libipopt.so.1.10.10
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7haiagg7h8d05llbvxbcxzvdk1ix2jja-ipopt-3.12.10/lib
patching script interpreter paths in /nix/store/7haiagg7h8d05llbvxbcxzvdk1ix2jja-ipopt-3.12.10
checking for references to /build in /nix/store/7haiagg7h8d05llbvxbcxzvdk1ix2jja-ipopt-3.12.10...
/nix/store/7haiagg7h8d05llbvxbcxzvdk1ix2jja-ipopt-3.12.10
```

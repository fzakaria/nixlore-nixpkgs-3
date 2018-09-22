From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luadbi: 0.5 -> 0.6
Date: Sat, 22 Sep 2018 00:46:18 +0000
Message-ID: <47156.c423704419@nixpkgs.nixlore.dev>
In-Reply-To: <47156@nixpkgs.nixlore.dev>
References: <47156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47156#issuecomment-423704419
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47156&attempt_id=600441ef-eefd-4f2d-b429-e2629987d733)

Attempted: luaPackages.luadbi

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/asdq6grnyj9j8d4vsqx11flkprsnqw58-lua5.2-luadbi-0.6
shrinking /nix/store/asdq6grnyj9j8d4vsqx11flkprsnqw58-lua5.2-luadbi-0.6/lib/lua/5.2/dbd/postgresql.so
shrinking /nix/store/asdq6grnyj9j8d4vsqx11flkprsnqw58-lua5.2-luadbi-0.6/lib/lua/5.2/dbd/mysql.so
shrinking /nix/store/asdq6grnyj9j8d4vsqx11flkprsnqw58-lua5.2-luadbi-0.6/lib/lua/5.2/dbd/sqlite3.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/asdq6grnyj9j8d4vsqx11flkprsnqw58-lua5.2-luadbi-0.6/lib
patching script interpreter paths in /nix/store/asdq6grnyj9j8d4vsqx11flkprsnqw58-lua5.2-luadbi-0.6
checking for references to /build in /nix/store/asdq6grnyj9j8d4vsqx11flkprsnqw58-lua5.2-luadbi-0.6...
/nix/store/asdq6grnyj9j8d4vsqx11flkprsnqw58-lua5.2-luadbi-0.6
```

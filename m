From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luadbi: 0.5 -> 0.6
Date: Sat, 22 Sep 2018 00:49:35 +0000
Message-ID: <47156.c423704685@nixpkgs.nixlore.dev>
In-Reply-To: <47156@nixpkgs.nixlore.dev>
References: <47156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47156#issuecomment-423704685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47156&attempt_id=1c1ed223-1267-4e74-99b1-23d1903bf1f7)

Attempted: luaPackages.luadbi

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zl04zwkfqx27gqqwhf7i3h6psc6ivhc2-lua5.2-luadbi-0.6
shrinking /nix/store/zl04zwkfqx27gqqwhf7i3h6psc6ivhc2-lua5.2-luadbi-0.6/lib/lua/5.2/dbd/sqlite3.so
shrinking /nix/store/zl04zwkfqx27gqqwhf7i3h6psc6ivhc2-lua5.2-luadbi-0.6/lib/lua/5.2/dbd/postgresql.so
shrinking /nix/store/zl04zwkfqx27gqqwhf7i3h6psc6ivhc2-lua5.2-luadbi-0.6/lib/lua/5.2/dbd/mysql.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zl04zwkfqx27gqqwhf7i3h6psc6ivhc2-lua5.2-luadbi-0.6/lib
patching script interpreter paths in /nix/store/zl04zwkfqx27gqqwhf7i3h6psc6ivhc2-lua5.2-luadbi-0.6
checking for references to /build in /nix/store/zl04zwkfqx27gqqwhf7i3h6psc6ivhc2-lua5.2-luadbi-0.6...
/nix/store/zl04zwkfqx27gqqwhf7i3h6psc6ivhc2-lua5.2-luadbi-0.6
```

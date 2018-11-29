From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix perl DBI package, missing \t in Makefile
Date: Thu, 29 Nov 2018 17:26:35 +0000
Message-ID: <51239.c442921093@nixpkgs.nixlore.dev>
In-Reply-To: <51239@nixpkgs.nixlore.dev>
References: <51239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51239#issuecomment-442921093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51239&attempt_id=c6d29b63-5624-425e-9640-8bfc6c9402f3)

Attempted: perlPackages.DBDSQLite

Partial log (click to expand)
```
strip is /nix/store/kjh00kmvpdvy82y17rxgj41c908my324-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sgzppnxyf2dg87wigqw1v586ffanr6i6-perl5.28.0-DBD-SQLite-1.58/lib
patching script interpreter paths in /nix/store/sgzppnxyf2dg87wigqw1v586ffanr6i6-perl5.28.0-DBD-SQLite-1.58
checking for references to /build/ in /nix/store/sgzppnxyf2dg87wigqw1v586ffanr6i6-perl5.28.0-DBD-SQLite-1.58...
shrinking RPATHs of ELF executables and libraries in /nix/store/5d9486mqd7ywip9l42qp05b21yf038bf-perl5.28.0-DBD-SQLite-1.58-devdoc
gzipping man pages under /nix/store/5d9486mqd7ywip9l42qp05b21yf038bf-perl5.28.0-DBD-SQLite-1.58-devdoc/share/man/
strip is /nix/store/kjh00kmvpdvy82y17rxgj41c908my324-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5d9486mqd7ywip9l42qp05b21yf038bf-perl5.28.0-DBD-SQLite-1.58-devdoc
checking for references to /build/ in /nix/store/5d9486mqd7ywip9l42qp05b21yf038bf-perl5.28.0-DBD-SQLite-1.58-devdoc...
/nix/store/sgzppnxyf2dg87wigqw1v586ffanr6i6-perl5.28.0-DBD-SQLite-1.58
```

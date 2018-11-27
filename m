From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (18.09) postgresql: Enable systemd integration for 9.6+
Date: Tue, 27 Nov 2018 19:56:56 +0000
Message-ID: <51137.c442195350@nixpkgs.nixlore.dev>
In-Reply-To: <51137@nixpkgs.nixlore.dev>
References: <51137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51137#issuecomment-442195350
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51137&attempt_id=e5d24ed8-09ed-41aa-a983-eb938040f8ca)

Attempted: postgresql

Partial log (click to expand)
```
checking for references to /build in /nix/store/40ldqq989dhybg5gq00l4walv42ny9qf-postgresql-9.6.11-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/wqnigx6pya6hfgvramxz0vxj7ynckz3c-postgresql-9.6.11-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/wqnigx6pya6hfgvramxz0vxj7ynckz3c-postgresql-9.6.11-doc
checking for references to /build in /nix/store/wqnigx6pya6hfgvramxz0vxj7ynckz3c-postgresql-9.6.11-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/p1via4mv23zqhhjhhxj1g5lzzpknfvl4-postgresql-9.6.11-man
gzipping man pages under /nix/store/p1via4mv23zqhhjhhxj1g5lzzpknfvl4-postgresql-9.6.11-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/p1via4mv23zqhhjhhxj1g5lzzpknfvl4-postgresql-9.6.11-man
checking for references to /build in /nix/store/p1via4mv23zqhhjhhxj1g5lzzpknfvl4-postgresql-9.6.11-man...
```

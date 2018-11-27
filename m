From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: disable parallel building on Darwin
Date: Tue, 27 Nov 2018 20:49:10 +0000
Message-ID: <51142.c442211687@nixpkgs.nixlore.dev>
In-Reply-To: <51142@nixpkgs.nixlore.dev>
References: <51142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51142#issuecomment-442211687
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51142&attempt_id=15f1e07f-9b34-4a39-b85c-a2ca29c11d90)

Attempted: postgresql

Partial log (click to expand)
```
checking for references to /build in /nix/store/k31n4pnq128dy17s2r920cnhxkf0k5h3-postgresql-9.6.10-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/apa12026lv7awimp6bikscdhs8v5lxi9-postgresql-9.6.10-doc
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/apa12026lv7awimp6bikscdhs8v5lxi9-postgresql-9.6.10-doc
checking for references to /build in /nix/store/apa12026lv7awimp6bikscdhs8v5lxi9-postgresql-9.6.10-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/kq16v1n6kz6gv8fs8zvg6kxizzsndmfp-postgresql-9.6.10-man
gzipping man pages under /nix/store/kq16v1n6kz6gv8fs8zvg6kxizzsndmfp-postgresql-9.6.10-man/share/man/
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/kq16v1n6kz6gv8fs8zvg6kxizzsndmfp-postgresql-9.6.10-man
checking for references to /build in /nix/store/kq16v1n6kz6gv8fs8zvg6kxizzsndmfp-postgresql-9.6.10-man...
```

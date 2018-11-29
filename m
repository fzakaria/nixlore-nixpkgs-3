From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix perl DBI package, missing \t in Makefile
Date: Thu, 29 Nov 2018 17:26:28 +0000
Message-ID: <51239.c442921041@nixpkgs.nixlore.dev>
In-Reply-To: <51239@nixpkgs.nixlore.dev>
References: <51239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51239#issuecomment-442921041
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51239&attempt_id=f12e6167-da0f-49c6-bfd8-a82eb9fa397a)

Attempted: perlPackages.DBDSQLite

Partial log (click to expand)
```
strip is /nix/store/ihlxs987hb1sbdidhvqfimfjlsyk04p0-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xxgfqicv307mxhygcd63pkw8fzr2c9q3-perl5.28.0-DBD-SQLite-1.58/lib
patching script interpreter paths in /nix/store/xxgfqicv307mxhygcd63pkw8fzr2c9q3-perl5.28.0-DBD-SQLite-1.58
checking for references to /build/ in /nix/store/xxgfqicv307mxhygcd63pkw8fzr2c9q3-perl5.28.0-DBD-SQLite-1.58...
shrinking RPATHs of ELF executables and libraries in /nix/store/3ybd0hzlmc8pw1w26g8hajf504sz6gmc-perl5.28.0-DBD-SQLite-1.58-devdoc
gzipping man pages under /nix/store/3ybd0hzlmc8pw1w26g8hajf504sz6gmc-perl5.28.0-DBD-SQLite-1.58-devdoc/share/man/
strip is /nix/store/ihlxs987hb1sbdidhvqfimfjlsyk04p0-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/3ybd0hzlmc8pw1w26g8hajf504sz6gmc-perl5.28.0-DBD-SQLite-1.58-devdoc
checking for references to /build/ in /nix/store/3ybd0hzlmc8pw1w26g8hajf504sz6gmc-perl5.28.0-DBD-SQLite-1.58-devdoc...
/nix/store/xxgfqicv307mxhygcd63pkw8fzr2c9q3-perl5.28.0-DBD-SQLite-1.58
```

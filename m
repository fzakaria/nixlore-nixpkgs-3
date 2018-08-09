From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql57: 5.7.22 -> 5.7.23
Date: Thu, 09 Aug 2018 19:33:05 +0000
Message-ID: <44740.c411871282@nixpkgs.nixlore.dev>
In-Reply-To: <44740@nixpkgs.nixlore.dev>
References: <44740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44740#issuecomment-411871282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44740&attempt_id=30b635ed-e123-4b51-9af3-75b2fe51a119)

Attempted: mysql57

Partial log (click to expand)
```
/nix/store/sh1fgm501y2xdrwf9c3b9rr2z3jlcg9c-mysql-5.7.23/share/mysql/mysqld_multi.server: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/sh1fgm501y2xdrwf9c3b9rr2z3jlcg9c-mysql-5.7.23/bin/mysql_config: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/sh1fgm501y2xdrwf9c3b9rr2z3jlcg9c-mysql-5.7.23/bin/mysqld_safe: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/sh1fgm501y2xdrwf9c3b9rr2z3jlcg9c-mysql-5.7.23...
shrinking RPATHs of ELF executables and libraries in /nix/store/k9lsg55qxmrvn7xz4bm8x2pnxpbzgmgb-mysql-5.7.23-static
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k9lsg55qxmrvn7xz4bm8x2pnxpbzgmgb-mysql-5.7.23-static/lib
patching script interpreter paths in /nix/store/k9lsg55qxmrvn7xz4bm8x2pnxpbzgmgb-mysql-5.7.23-static
checking for references to /build in /nix/store/k9lsg55qxmrvn7xz4bm8x2pnxpbzgmgb-mysql-5.7.23-static...
/nix/store/sh1fgm501y2xdrwf9c3b9rr2z3jlcg9c-mysql-5.7.23
```

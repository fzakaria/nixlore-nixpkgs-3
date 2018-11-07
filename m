From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sqlite: 3.24.0 -> 3.25.3
Date: Wed, 07 Nov 2018 08:05:28 +0000
Message-ID: <46852.c436537899@nixpkgs.nixlore.dev>
In-Reply-To: <46852@nixpkgs.nixlore.dev>
References: <46852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46852#issuecomment-436537899
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46852&attempt_id=ead2225a-8f22-45a5-a18a-ee3ebfab8c69)

Attempted: sqlite-analyzer

Partial log (click to expand)
```
libtool: link: gcc -g -O2 -DSQLITE_OS_UNIX=1 -I. -I/build/sqlite-src-3250300/src -I/build/sqlite-src-3250300/ext/rtree -I/build/sqlite-src-3250300/ext/icu -I/build/sqlite-src-3250300/ext/fts3 -I/build/sqlite-src-3250300/ext/async -I/build/sqlite-src-3250300/ext/session -D_HAVE_SQLITE_CONFIG_H -DBUILD_sqlite -DNDEBUG -I/nix/store/94wb9bbmgz4pssjyc3i1mrn1l7qklx4j-tcl-8.6.6/include -DSQLITE_THREADSAFE=1 sqlite3_analyzer.c -o sqlite3_analyzer  -L/nix/store/94wb9bbmgz4pssjyc3i1mrn1l7qklx4j-tcl-8.6.6/lib -ltcl8.6 -ldl -lpthread
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8npkp4g2p60g5821qy3hwyg9kb68rl19-sqlite-analyzer-3.25.3
shrinking /nix/store/8npkp4g2p60g5821qy3hwyg9kb68rl19-sqlite-analyzer-3.25.3/bin/sqlite3_analyzer
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8npkp4g2p60g5821qy3hwyg9kb68rl19-sqlite-analyzer-3.25.3/bin
patching script interpreter paths in /nix/store/8npkp4g2p60g5821qy3hwyg9kb68rl19-sqlite-analyzer-3.25.3
checking for references to /build in /nix/store/8npkp4g2p60g5821qy3hwyg9kb68rl19-sqlite-analyzer-3.25.3...
/nix/store/8npkp4g2p60g5821qy3hwyg9kb68rl19-sqlite-analyzer-3.25.3
```

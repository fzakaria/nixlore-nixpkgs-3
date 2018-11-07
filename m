From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sqlite: 3.24.0 -> 3.25.3
Date: Wed, 07 Nov 2018 08:10:29 +0000
Message-ID: <46852.c436539084@nixpkgs.nixlore.dev>
In-Reply-To: <46852@nixpkgs.nixlore.dev>
References: <46852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46852#issuecomment-436539084
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46852&attempt_id=915012fb-8b67-4656-b2a2-650d47c12562)

Attempted: sqlite-analyzer

Partial log (click to expand)
```
libtool: link: gcc -g -O2 -DSQLITE_OS_UNIX=1 -I. -I/build/sqlite-src-3250300/src -I/build/sqlite-src-3250300/ext/rtree -I/build/sqlite-src-3250300/ext/icu -I/build/sqlite-src-3250300/ext/fts3 -I/build/sqlite-src-3250300/ext/async -I/build/sqlite-src-3250300/ext/session -D_HAVE_SQLITE_CONFIG_H -DBUILD_sqlite -DNDEBUG -I/nix/store/nnpjmjngs84qyr44l9xwirn8d44g60hg-tcl-8.6.6/include -DSQLITE_THREADSAFE=1 sqlite3_analyzer.c -o sqlite3_analyzer  -L/nix/store/nnpjmjngs84qyr44l9xwirn8d44g60hg-tcl-8.6.6/lib -ltcl8.6 -ldl -lpthread
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/clssricsysk48vd4nnxgywj8z3r5h455-sqlite-analyzer-3.25.3
shrinking /nix/store/clssricsysk48vd4nnxgywj8z3r5h455-sqlite-analyzer-3.25.3/bin/sqlite3_analyzer
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/clssricsysk48vd4nnxgywj8z3r5h455-sqlite-analyzer-3.25.3/bin
patching script interpreter paths in /nix/store/clssricsysk48vd4nnxgywj8z3r5h455-sqlite-analyzer-3.25.3
checking for references to /build in /nix/store/clssricsysk48vd4nnxgywj8z3r5h455-sqlite-analyzer-3.25.3...
/nix/store/clssricsysk48vd4nnxgywj8z3r5h455-sqlite-analyzer-3.25.3
```

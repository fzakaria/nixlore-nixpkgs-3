From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.kdb: 3.0.2 -> 3.1.0
Date: Tue, 20 Mar 2018 15:19:25 +0000
Message-ID: <37456.c374637037@nixpkgs.nixlore.dev>
In-Reply-To: <37456@nixpkgs.nixlore.dev>
References: <37456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37456#issuecomment-374637037
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37456&attempt_id=1c14cb56-cb1e-439d-ae10-ea470b1dd531)

Attempted: libsForQt5.kdb

Partial log (click to expand)
```
shrinking /nix/store/vajrpdha31n1hcrpw5bj22rmwb5k53fq-kdb-3.1.0/lib/qt-5.10/plugins/kdb3/kdb_postgresqldriver.so
shrinking /nix/store/vajrpdha31n1hcrpw5bj22rmwb5k53fq-kdb-3.1.0/lib/qt-5.10/plugins/kdb3/kdb_mysqldriver.so
shrinking /nix/store/vajrpdha31n1hcrpw5bj22rmwb5k53fq-kdb-3.1.0/lib/qt-5.10/plugins/kdb3/sqlite3/kdb_sqlite_icu.so
shrinking /nix/store/vajrpdha31n1hcrpw5bj22rmwb5k53fq-kdb-3.1.0/lib/qt-5.10/plugins/kdb3/kdb_sqlitedriver.so
shrinking /nix/store/vajrpdha31n1hcrpw5bj22rmwb5k53fq-kdb-3.1.0/lib/libKDb3.so.4.1.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vajrpdha31n1hcrpw5bj22rmwb5k53fq-kdb-3.1.0/lib  /nix/store/vajrpdha31n1hcrpw5bj22rmwb5k53fq-kdb-3.1.0/bin
patching script interpreter paths in /nix/store/vajrpdha31n1hcrpw5bj22rmwb5k53fq-kdb-3.1.0
checking for references to /build in /nix/store/vajrpdha31n1hcrpw5bj22rmwb5k53fq-kdb-3.1.0...
postPatchMkspecs
```

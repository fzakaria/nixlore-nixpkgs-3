From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.kdb: 3.0.2 -> 3.1.0
Date: Tue, 20 Mar 2018 15:16:09 +0000
Message-ID: <37456.c374635885@nixpkgs.nixlore.dev>
In-Reply-To: <37456@nixpkgs.nixlore.dev>
References: <37456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37456#issuecomment-374635885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37456&attempt_id=05e895dd-3491-4a0d-a743-8af242bdc5c9)

Attempted: libsForQt5.kdb

Partial log (click to expand)
```
shrinking /nix/store/kwqmfzhd5nvn3c8pn2vraf1b61y0ndgh-kdb-3.1.0/lib/libKDb3.so.4.1.0
shrinking /nix/store/kwqmfzhd5nvn3c8pn2vraf1b61y0ndgh-kdb-3.1.0/lib/qt-5.10/plugins/kdb3/sqlite3/kdb_sqlite_icu.so
shrinking /nix/store/kwqmfzhd5nvn3c8pn2vraf1b61y0ndgh-kdb-3.1.0/lib/qt-5.10/plugins/kdb3/kdb_mysqldriver.so
shrinking /nix/store/kwqmfzhd5nvn3c8pn2vraf1b61y0ndgh-kdb-3.1.0/lib/qt-5.10/plugins/kdb3/kdb_sqlitedriver.so
shrinking /nix/store/kwqmfzhd5nvn3c8pn2vraf1b61y0ndgh-kdb-3.1.0/lib/qt-5.10/plugins/kdb3/kdb_postgresqldriver.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kwqmfzhd5nvn3c8pn2vraf1b61y0ndgh-kdb-3.1.0/lib  /nix/store/kwqmfzhd5nvn3c8pn2vraf1b61y0ndgh-kdb-3.1.0/bin
patching script interpreter paths in /nix/store/kwqmfzhd5nvn3c8pn2vraf1b61y0ndgh-kdb-3.1.0
checking for references to /tmp/nix-build-kdb-3.1.0.drv-0 in /nix/store/kwqmfzhd5nvn3c8pn2vraf1b61y0ndgh-kdb-3.1.0...
postPatchMkspecs
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymssql: init at 2.1.4
Date: Fri, 23 Nov 2018 12:34:55 +0000
Message-ID: <50699.c441230435@nixpkgs.nixlore.dev>
In-Reply-To: <50699@nixpkgs.nixlore.dev>
References: <50699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50699#issuecomment-441230435
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50699&attempt_id=22ac285b-9058-4602-b85a-3b3cfee5710f)

Attempted: python2.pkgs.pymssql, python3.pkgs.pymssql

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lyjfmmv66kyfh46qwqilwnwcc6biw2gz-python3.7-pymssql-2.1.4
shrinking /nix/store/lyjfmmv66kyfh46qwqilwnwcc6biw2gz-python3.7-pymssql-2.1.4/lib/python3.7/site-packages/pymssql.cpython-37m-x86_64-linux-gnu.so
shrinking /nix/store/lyjfmmv66kyfh46qwqilwnwcc6biw2gz-python3.7-pymssql-2.1.4/lib/python3.7/site-packages/_mssql.cpython-37m-x86_64-linux-gnu.so
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lyjfmmv66kyfh46qwqilwnwcc6biw2gz-python3.7-pymssql-2.1.4/lib
patching script interpreter paths in /nix/store/lyjfmmv66kyfh46qwqilwnwcc6biw2gz-python3.7-pymssql-2.1.4
checking for references to /build in /nix/store/lyjfmmv66kyfh46qwqilwnwcc6biw2gz-python3.7-pymssql-2.1.4...
/nix/store/aaxc22j5lk28rb56ih9xzk7v0sfr3ff3-python2.7-pymssql-2.1.4
/nix/store/lyjfmmv66kyfh46qwqilwnwcc6biw2gz-python3.7-pymssql-2.1.4
```

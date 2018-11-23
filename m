From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymssql: init at 2.1.4
Date: Fri, 23 Nov 2018 12:33:55 +0000
Message-ID: <50699.c441230227@nixpkgs.nixlore.dev>
In-Reply-To: <50699@nixpkgs.nixlore.dev>
References: <50699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50699#issuecomment-441230227
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50699&attempt_id=b533d58d-59ad-44d3-a7a5-d391889ea5e6)

Attempted: python2.pkgs.pymssql, python3.pkgs.pymssql

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h3id44b8pgwjg431pp35mp3ykfl7z3c7-python3.7-pymssql-2.1.4
shrinking /nix/store/h3id44b8pgwjg431pp35mp3ykfl7z3c7-python3.7-pymssql-2.1.4/lib/python3.7/site-packages/_mssql.cpython-37m-aarch64-linux-gnu.so
shrinking /nix/store/h3id44b8pgwjg431pp35mp3ykfl7z3c7-python3.7-pymssql-2.1.4/lib/python3.7/site-packages/pymssql.cpython-37m-aarch64-linux-gnu.so
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h3id44b8pgwjg431pp35mp3ykfl7z3c7-python3.7-pymssql-2.1.4/lib
patching script interpreter paths in /nix/store/h3id44b8pgwjg431pp35mp3ykfl7z3c7-python3.7-pymssql-2.1.4
checking for references to /build in /nix/store/h3id44b8pgwjg431pp35mp3ykfl7z3c7-python3.7-pymssql-2.1.4...
/nix/store/ij95pfgv3s746pvl5yfwq6qygwdc8pk4-python2.7-pymssql-2.1.4
/nix/store/h3id44b8pgwjg431pp35mp3ykfl7z3c7-python3.7-pymssql-2.1.4
```

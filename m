From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyodbc: fix build
Date: Sat, 15 Sep 2018 15:48:44 +0000
Message-ID: <46703.c421589747@nixpkgs.nixlore.dev>
In-Reply-To: <46703@nixpkgs.nixlore.dev>
References: <46703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46703#issuecomment-421589747
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46703&attempt_id=938e9e1c-4530-44ba-9bcc-457f9766ff8c)

Attempted: python27Packages.pyodbc, python36Packages.pyodbc

Partial log (click to expand)
```
/build/pyodbc-4.0.24
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dnhchvc5kwqn7x3vwb6cz16rlks379xx-python3.6-pyodbc-4.0.24
shrinking /nix/store/dnhchvc5kwqn7x3vwb6cz16rlks379xx-python3.6-pyodbc-4.0.24/lib/python3.6/site-packages/pyodbc.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dnhchvc5kwqn7x3vwb6cz16rlks379xx-python3.6-pyodbc-4.0.24/lib
patching script interpreter paths in /nix/store/dnhchvc5kwqn7x3vwb6cz16rlks379xx-python3.6-pyodbc-4.0.24
checking for references to /build in /nix/store/dnhchvc5kwqn7x3vwb6cz16rlks379xx-python3.6-pyodbc-4.0.24...
/nix/store/37bm3i2c1cphbcdknlglkwipd2y3kdvm-python2.7-pyodbc-4.0.24
/nix/store/dnhchvc5kwqn7x3vwb6cz16rlks379xx-python3.6-pyodbc-4.0.24
```

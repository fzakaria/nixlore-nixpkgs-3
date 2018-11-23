From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymssql: init at 2.1.4
Date: Fri, 23 Nov 2018 12:33:47 +0000
Message-ID: <50699.c441230190@nixpkgs.nixlore.dev>
In-Reply-To: <50699@nixpkgs.nixlore.dev>
References: <50699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50699#issuecomment-441230190
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50699&attempt_id=a68aa260-adb8-4260-8d03-7845d557b979)

Attempted: python2.pkgs.pymssql, python3.pkgs.pymssql

Partial log (click to expand)
```
Processing ./pymssql-2.1.4-cp37-cp37m-macosx_10_6_x86_64.whl
Installing collected packages: pymssql
Successfully installed pymssql-2.1.4
/private/tmp/nix-build-python3.7-pymssql-2.1.4.drv-0/pymssql-2.1.4
post-installation fixup
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/s429mp3qb281qpjg058c24rfigdmymsw-python3.7-pymssql-2.1.4/lib
patching script interpreter paths in /nix/store/s429mp3qb281qpjg058c24rfigdmymsw-python3.7-pymssql-2.1.4
/nix/store/cjm097p9fw0g3ggqz6w6cmdbbl1fhk05-python2.7-pymssql-2.1.4
/nix/store/s429mp3qb281qpjg058c24rfigdmymsw-python3.7-pymssql-2.1.4
```

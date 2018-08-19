From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: Add darwin support
Date: Sun, 19 Aug 2018 14:15:59 +0000
Message-ID: <45013.c414130664@nixpkgs.nixlore.dev>
In-Reply-To: <45013@nixpkgs.nixlore.dev>
References: <45013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45013#issuecomment-414130664
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45013&attempt_id=c973caab-be0f-4c69-bc9d-6c4e15a64399)

Attempted: fflas-ffpack

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/idipsnnd3pzyhblfczayhr8dnn0ab5ia-fflas-ffpack-2.3.2
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/idipsnnd3pzyhblfczayhr8dnn0ab5ia-fflas-ffpack-2.3.2/lib  /nix/store/idipsnnd3pzyhblfczayhr8dnn0ab5ia-fflas-ffpack-2.3.2/bin
patching script interpreter paths in /nix/store/idipsnnd3pzyhblfczayhr8dnn0ab5ia-fflas-ffpack-2.3.2
/nix/store/idipsnnd3pzyhblfczayhr8dnn0ab5ia-fflas-ffpack-2.3.2/bin/fflas-ffpack-config: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/idipsnnd3pzyhblfczayhr8dnn0ab5ia-fflas-ffpack-2.3.2...
/nix/store/idipsnnd3pzyhblfczayhr8dnn0ab5ia-fflas-ffpack-2.3.2
```

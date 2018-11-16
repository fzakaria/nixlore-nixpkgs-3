From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.1.1 -> 8.2
Date: Fri, 16 Nov 2018 04:03:13 +0000
Message-ID: <50444.c439275113@nixpkgs.nixlore.dev>
In-Reply-To: <50444@nixpkgs.nixlore.dev>
References: <50444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50444#issuecomment-439275113
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50444&attempt_id=d0fa7122-7591-470f-8ce5-6e04d83e54b2)

Attempted: gdb

Partial log (click to expand)
```
shrinking /nix/store/mjjipwxqqydpj8ynibj0wwdf3wprqbbg-gdb-8.2/bin/gdb
shrinking /nix/store/mjjipwxqqydpj8ynibj0wwdf3wprqbbg-gdb-8.2/bin/run
gzipping man pages under /nix/store/mjjipwxqqydpj8ynibj0wwdf3wprqbbg-gdb-8.2/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mjjipwxqqydpj8ynibj0wwdf3wprqbbg-gdb-8.2/lib  /nix/store/mjjipwxqqydpj8ynibj0wwdf3wprqbbg-gdb-8.2/bin
patching script interpreter paths in /nix/store/mjjipwxqqydpj8ynibj0wwdf3wprqbbg-gdb-8.2
/nix/store/mjjipwxqqydpj8ynibj0wwdf3wprqbbg-gdb-8.2/bin/gdb-add-index: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/mjjipwxqqydpj8ynibj0wwdf3wprqbbg-gdb-8.2/bin/gcore: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/mjjipwxqqydpj8ynibj0wwdf3wprqbbg-gdb-8.2...
/nix/store/mjjipwxqqydpj8ynibj0wwdf3wprqbbg-gdb-8.2
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.1.1 -> 8.2
Date: Fri, 16 Nov 2018 04:51:33 +0000
Message-ID: <50444.c439281487@nixpkgs.nixlore.dev>
In-Reply-To: <50444@nixpkgs.nixlore.dev>
References: <50444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50444#issuecomment-439281487
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50444&attempt_id=09e9af98-2b93-44b5-a5ed-624e7b7a8c46)

Attempted: gdb

Partial log (click to expand)
```
make[2]: Leaving directory '/private/tmp/nix-build-gdb-8.2.drv-0/gdb-8.2/gdb'
make[1]: Nothing to be done for 'install-target'.
make[1]: Leaving directory '/private/tmp/nix-build-gdb-8.2.drv-0/gdb-8.2'
removed '/nix/store/cdfryypx8mc2nq3g5y2zsc8qyqkdiab6-gdb-8.2/share/info/bfd.info'
post-installation fixup
gzipping man pages under /nix/store/cdfryypx8mc2nq3g5y2zsc8qyqkdiab6-gdb-8.2/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cdfryypx8mc2nq3g5y2zsc8qyqkdiab6-gdb-8.2/bin
patching script interpreter paths in /nix/store/cdfryypx8mc2nq3g5y2zsc8qyqkdiab6-gdb-8.2
/nix/store/cdfryypx8mc2nq3g5y2zsc8qyqkdiab6-gdb-8.2/bin/gdb-add-index: interpreter directive changed from " /bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
```

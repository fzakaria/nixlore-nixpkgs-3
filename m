From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.7.0 -> 1.7.1
Date: Mon, 07 May 2018 03:24:26 +0000
Message-ID: <40060.c386947458@nixpkgs.nixlore.dev>
In-Reply-To: <40060@nixpkgs.nixlore.dev>
References: <40060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40060#issuecomment-386947458
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40060&attempt_id=07af7365-6c65-48ad-bedb-4dbf7354df36)

Attempted: unbound

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/s8sdf8mcrq3zzx5ac9d2d94nnz0znrix-unbound-1.7.1/lib  /nix/store/s8sdf8mcrq3zzx5ac9d2d94nnz0znrix-unbound-1.7.1/bin
patching script interpreter paths in /nix/store/s8sdf8mcrq3zzx5ac9d2d94nnz0znrix-unbound-1.7.1
/nix/store/s8sdf8mcrq3zzx5ac9d2d94nnz0znrix-unbound-1.7.1/bin/unbound-control-setup: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wk1vlf0b90qyqpk447ifhrw5da82xbdw-unbound-1.7.1-lib/lib
patching script interpreter paths in /nix/store/wk1vlf0b90qyqpk447ifhrw5da82xbdw-unbound-1.7.1-lib
gzipping man pages under /nix/store/hh971vmbqim3lg27l1093di30xkbam22-unbound-1.7.1-man/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/hh971vmbqim3lg27l1093di30xkbam22-unbound-1.7.1-man
/nix/store/s8sdf8mcrq3zzx5ac9d2d94nnz0znrix-unbound-1.7.1
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add bliss package
Date: Wed, 04 Jul 2018 11:06:23 +0000
Message-ID: <42897.c402446348@nixpkgs.nixlore.dev>
In-Reply-To: <42897@nixpkgs.nixlore.dev>
References: <42897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42897#issuecomment-402446348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42897&attempt_id=0ed002a5-7153-4540-baae-ff04e58366db)

Attempted: bliss

Partial log (click to expand)
```
g++ -I. -g -Wall --pedantic -O9 -fPIC -o bliss bliss.o defs.o graph.o partition.o orbit.o uintseqhash.o heap.o timer.o utils.o bliss_C.o
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k136g5syl4k4dqgwdpy33zmyl8r3jbgr-bliss-0.73
shrinking /nix/store/k136g5syl4k4dqgwdpy33zmyl8r3jbgr-bliss-0.73/bin/bliss
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k136g5syl4k4dqgwdpy33zmyl8r3jbgr-bliss-0.73/lib  /nix/store/k136g5syl4k4dqgwdpy33zmyl8r3jbgr-bliss-0.73/bin
patching script interpreter paths in /nix/store/k136g5syl4k4dqgwdpy33zmyl8r3jbgr-bliss-0.73
checking for references to /build in /nix/store/k136g5syl4k4dqgwdpy33zmyl8r3jbgr-bliss-0.73...
/nix/store/k136g5syl4k4dqgwdpy33zmyl8r3jbgr-bliss-0.73
```

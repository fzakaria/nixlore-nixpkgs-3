From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bliss: fix header location
Date: Mon, 16 Jul 2018 04:09:07 +0000
Message-ID: <43170.c405145207@nixpkgs.nixlore.dev>
In-Reply-To: <43170@nixpkgs.nixlore.dev>
References: <43170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43170#issuecomment-405145207
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43170&attempt_id=4beab4bd-d058-4377-a5e2-c9bf3b23b540)

Attempted: bliss

The following builds were skipped because they don't evaluate on x86_64-linux: scipoptsuite

Partial log (click to expand)
```
g++ -I. -g -Wall --pedantic -O9 -fPIC -o bliss bliss.o defs.o graph.o partition.o orbit.o uintseqhash.o heap.o timer.o utils.o bliss_C.o 
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cymi9fh3v81mrx8rpkn3j3168nbcrf4v-bliss-0.73
shrinking /nix/store/cymi9fh3v81mrx8rpkn3j3168nbcrf4v-bliss-0.73/bin/bliss
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cymi9fh3v81mrx8rpkn3j3168nbcrf4v-bliss-0.73/lib  /nix/store/cymi9fh3v81mrx8rpkn3j3168nbcrf4v-bliss-0.73/bin 
patching script interpreter paths in /nix/store/cymi9fh3v81mrx8rpkn3j3168nbcrf4v-bliss-0.73
checking for references to /tmp/nix-build-bliss-0.73.drv-0 in /nix/store/cymi9fh3v81mrx8rpkn3j3168nbcrf4v-bliss-0.73...
/nix/store/cymi9fh3v81mrx8rpkn3j3168nbcrf4v-bliss-0.73
```

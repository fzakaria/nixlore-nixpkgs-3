From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltl2ba: 1.2b1 -> 1.2
Date: Mon, 19 Nov 2018 11:12:29 +0000
Message-ID: <50703.c439857368@nixpkgs.nixlore.dev>
In-Reply-To: <50703@nixpkgs.nixlore.dev>
References: <50703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50703#issuecomment-439857368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50703&attempt_id=a4840bcd-dff8-41c7-bc9f-a8a3b29b56f2)

Attempted: ltl2ba

Partial log (click to expand)
```
clang -O3 -ansi -DNXT   -c -o alternating.o alternating.c
clang -O3 -ansi -DNXT   -c -o generalized.o generalized.c
clang -O3 -ansi -DNXT -o ltl2ba parse.o lex.o main.o trans.o buchi.o set.o mem.o rewrt.o cache.o alternating.o generalized.o
clang-5.0: warning: argument unused during compilation: '-ansi' [-Wunused-command-line-argument]
installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wfx3j1kwjagzkr8ig18yipnsd32f2wy9-ltl2ba-1.2/bin
patching script interpreter paths in /nix/store/wfx3j1kwjagzkr8ig18yipnsd32f2wy9-ltl2ba-1.2
/nix/store/wfx3j1kwjagzkr8ig18yipnsd32f2wy9-ltl2ba-1.2
```

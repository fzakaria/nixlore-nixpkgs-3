From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltl2ba: 1.1 -> 1.2b1
Date: Thu, 15 Mar 2018 04:44:33 +0000
Message-ID: <37063.c373259385@nixpkgs.nixlore.dev>
In-Reply-To: <37063@nixpkgs.nixlore.dev>
References: <37063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37063#issuecomment-373259385
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37063&attempt_id=706f62b4-dd55-47cd-96a9-67ea21388a6d)

Attempted: ltl2ba

Partial log (click to expand)
```
                                 ^
4 warnings generated.
clang -O3 -ansi -DNXT -o ltl2ba parse.o lex.o main.o trans.o buchi.o set.o mem.o rewrt.o cache.o alternating.o generalized.o
clang-5.0: warning: argument unused during compilation: '-ansi' [-Wunused-command-line-argument]
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/q3vclmddi33pdh9hckxv4s02v72f22ah-ltl2ba-1.2b1/bin
patching script interpreter paths in /nix/store/q3vclmddi33pdh9hckxv4s02v72f22ah-ltl2ba-1.2b1
/nix/store/q3vclmddi33pdh9hckxv4s02v72f22ah-ltl2ba-1.2b1
```

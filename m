From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltl2ba: 1.2b1 -> 1.2
Date: Mon, 19 Nov 2018 11:12:21 +0000
Message-ID: <50703.c439857332@nixpkgs.nixlore.dev>
In-Reply-To: <50703@nixpkgs.nixlore.dev>
References: <50703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50703#issuecomment-439857332
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50703&attempt_id=e71626ba-4475-49b1-a39c-dcbcc75274ea)

Attempted: ltl2ba

Partial log (click to expand)
```
gcc -O3 -ansi -DNXT -o ltl2ba parse.o lex.o main.o trans.o buchi.o set.o mem.o rewrt.o cache.o alternating.o generalized.o
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v4rq7a7nhk16fvwni08v4lqwgwqz70fg-ltl2ba-1.2
shrinking /nix/store/v4rq7a7nhk16fvwni08v4lqwgwqz70fg-ltl2ba-1.2/bin/ltl2ba
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v4rq7a7nhk16fvwni08v4lqwgwqz70fg-ltl2ba-1.2/bin
patching script interpreter paths in /nix/store/v4rq7a7nhk16fvwni08v4lqwgwqz70fg-ltl2ba-1.2
checking for references to /build in /nix/store/v4rq7a7nhk16fvwni08v4lqwgwqz70fg-ltl2ba-1.2...
/nix/store/v4rq7a7nhk16fvwni08v4lqwgwqz70fg-ltl2ba-1.2
```

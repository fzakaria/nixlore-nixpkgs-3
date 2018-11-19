From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltl2ba: 1.2b1 -> 1.2
Date: Mon, 19 Nov 2018 11:12:35 +0000
Message-ID: <50703.c439857409@nixpkgs.nixlore.dev>
In-Reply-To: <50703@nixpkgs.nixlore.dev>
References: <50703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50703#issuecomment-439857409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50703&attempt_id=2bbd9f68-04bb-4e5b-8043-f039304e1d13)

Attempted: ltl2ba

Partial log (click to expand)
```
gcc -O3 -ansi -DNXT -o ltl2ba parse.o lex.o main.o trans.o buchi.o set.o mem.o rewrt.o cache.o alternating.o generalized.o
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0cglzcr8pibg11a2abdpqwc9jjsaf7kj-ltl2ba-1.2
shrinking /nix/store/0cglzcr8pibg11a2abdpqwc9jjsaf7kj-ltl2ba-1.2/bin/ltl2ba
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0cglzcr8pibg11a2abdpqwc9jjsaf7kj-ltl2ba-1.2/bin
patching script interpreter paths in /nix/store/0cglzcr8pibg11a2abdpqwc9jjsaf7kj-ltl2ba-1.2
checking for references to /build in /nix/store/0cglzcr8pibg11a2abdpqwc9jjsaf7kj-ltl2ba-1.2...
/nix/store/0cglzcr8pibg11a2abdpqwc9jjsaf7kj-ltl2ba-1.2
```

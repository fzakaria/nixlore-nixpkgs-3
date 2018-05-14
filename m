From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byacc: 20170709 -> 20180510
Date: Mon, 14 May 2018 13:06:03 +0000
Message-ID: <40499.c388809431@nixpkgs.nixlore.dev>
In-Reply-To: <40499@nixpkgs.nixlore.dev>
References: <40499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40499#issuecomment-388809431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40499&attempt_id=f3b8061e-446a-41c7-a7b8-24c768b107af)

Attempted: byacc

Partial log (click to expand)
```
/nix/store/k6pzkhdivfd205wg942m98n198pklhg3-coreutils-8.29/bin/install -c -m 644 ./yacc.1 /nix/store/0f0zqi48rj7frjx5wdj1mr2i73y8pnm2-byacc-20180510/share/man/man1/`echo yacc.1| sed 's/1$//'|sed 's,x,x,'|sed 's/$/1/'`
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0f0zqi48rj7frjx5wdj1mr2i73y8pnm2-byacc-20180510
shrinking /nix/store/0f0zqi48rj7frjx5wdj1mr2i73y8pnm2-byacc-20180510/bin/yacc
gzipping man pages under /nix/store/0f0zqi48rj7frjx5wdj1mr2i73y8pnm2-byacc-20180510/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0f0zqi48rj7frjx5wdj1mr2i73y8pnm2-byacc-20180510/bin
patching script interpreter paths in /nix/store/0f0zqi48rj7frjx5wdj1mr2i73y8pnm2-byacc-20180510
checking for references to /build in /nix/store/0f0zqi48rj7frjx5wdj1mr2i73y8pnm2-byacc-20180510...
/nix/store/0f0zqi48rj7frjx5wdj1mr2i73y8pnm2-byacc-20180510
```

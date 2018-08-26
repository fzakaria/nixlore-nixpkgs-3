From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sympy: 1.1.1 -> 1.2
Date: Sun, 26 Aug 2018 18:02:23 +0000
Message-ID: <45656.c416057143@nixpkgs.nixlore.dev>
In-Reply-To: <45656@nixpkgs.nixlore.dev>
References: <45656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45656#issuecomment-416057143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45656&attempt_id=069d16d2-cd00-4bfd-b56b-c8a4900df3a7)

Attempted: python2Packages.sympy, python3Packages.sympy

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/rxdn6sag960d3j1a9yrlg658nznrz817-python3.6-sympy-1.2
gzipping man pages under /nix/store/rxdn6sag960d3j1a9yrlg658nznrz817-python3.6-sympy-1.2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rxdn6sag960d3j1a9yrlg658nznrz817-python3.6-sympy-1.2/lib  /nix/store/rxdn6sag960d3j1a9yrlg658nznrz817-python3.6-sympy-1.2/bin
wrapping `/nix/store/5d6vnm4n097wkwvk51bkj6fcf661pphr-python2.7-sympy-1.2/bin/isympy'...
patching script interpreter paths in /nix/store/rxdn6sag960d3j1a9yrlg658nznrz817-python3.6-sympy-1.2
checking for references to /build in /nix/store/rxdn6sag960d3j1a9yrlg658nznrz817-python3.6-sympy-1.2...
wrapping `/nix/store/rxdn6sag960d3j1a9yrlg658nznrz817-python3.6-sympy-1.2/bin/isympy'...
/nix/store/5d6vnm4n097wkwvk51bkj6fcf661pphr-python2.7-sympy-1.2
/nix/store/rxdn6sag960d3j1a9yrlg658nznrz817-python3.6-sympy-1.2
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sympy: 1.2 -> 1.3
Date: Tue, 30 Oct 2018 12:18:50 +0000
Message-ID: <49452.c434278270@nixpkgs.nixlore.dev>
In-Reply-To: <49452@nixpkgs.nixlore.dev>
References: <49452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49452#issuecomment-434278270
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49452&attempt_id=33761c58-d72b-48a1-907f-3f18eb6fdf85)

Attempted: python2.pkgs.sympy, python3.pkgs.sympy

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3fbvqaxzcswfbg71v8hyzwks8lk510ga-python3.6-sympy-1.3
gzipping man pages under /nix/store/3fbvqaxzcswfbg71v8hyzwks8lk510ga-python3.6-sympy-1.3/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3fbvqaxzcswfbg71v8hyzwks8lk510ga-python3.6-sympy-1.3/lib  /nix/store/3fbvqaxzcswfbg71v8hyzwks8lk510ga-python3.6-sympy-1.3/bin
patching script interpreter paths in /nix/store/3fbvqaxzcswfbg71v8hyzwks8lk510ga-python3.6-sympy-1.3
checking for references to /build in /nix/store/3fbvqaxzcswfbg71v8hyzwks8lk510ga-python3.6-sympy-1.3...
wrapping `/nix/store/3fbvqaxzcswfbg71v8hyzwks8lk510ga-python3.6-sympy-1.3/bin/isympy'...
/nix/store/9ni9hhac2dc76xvks6ndw1hcjf9v6h33-python2.7-sympy-1.3
/nix/store/3fbvqaxzcswfbg71v8hyzwks8lk510ga-python3.6-sympy-1.3
```

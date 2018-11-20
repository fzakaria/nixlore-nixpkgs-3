From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imlib2: 1.5.0 -> 1.5.1
Date: Tue, 20 Nov 2018 20:36:01 +0000
Message-ID: <50715.c440420569@nixpkgs.nixlore.dev>
In-Reply-To: <50715@nixpkgs.nixlore.dev>
References: <50715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50715#issuecomment-440420569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50715&attempt_id=275ff11b-bca5-46c4-9e4a-48d71f67aa06)

Attempted: feh

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/s61gav7g4plisaxkvyg5b5yiaq434xw7-feh-3.0-man
gzipping man pages under /nix/store/s61gav7g4plisaxkvyg5b5yiaq434xw7-feh-3.0-man/share/man/
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/s61gav7g4plisaxkvyg5b5yiaq434xw7-feh-3.0-man
checking for references to /build/ in /nix/store/s61gav7g4plisaxkvyg5b5yiaq434xw7-feh-3.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/z5pdjqnswll8v55yx0wa4j4ka3gbw0lx-feh-3.0-doc
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/z5pdjqnswll8v55yx0wa4j4ka3gbw0lx-feh-3.0-doc
checking for references to /build/ in /nix/store/z5pdjqnswll8v55yx0wa4j4ka3gbw0lx-feh-3.0-doc...
/nix/store/w5n2jhbczh4b39xna0fcmsasgp5n0y0s-feh-3.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signify: init at v24
Date: Thu, 25 Oct 2018 18:02:47 +0000
Message-ID: <48927.c433149198@nixpkgs.nixlore.dev>
In-Reply-To: <48927@nixpkgs.nixlore.dev>
References: <48927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48927#issuecomment-433149198
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48927&attempt_id=49ae4c06-e8b8-4382-bf46-fd9cb606a6d9)

Attempted: signify

Partial log (click to expand)
```
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash
/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash: git: command not found
gcc -I/nix/store/bg9nfv6bp21cg81v83raafwci74fxvn3-libbsd-0.9.1/include -Wall -include compat.h -DBUNDLED_BZERO=1  -c -o crypto_api.o crypto_api.c
/nix/store/xs8x90rif8vp3ymhdyqpc66cx0l7s2c9-gcc-wrapper-7.3.0/bin/as: assembler (clang) not installed
make: *** [<builtin>: crypto_api.o] Error 1
builder for '/nix/store/y44rji9brqv173hx5pg92nj130b2c4g6-signify-24.drv' failed with exit code 2
error: build of '/nix/store/y44rji9brqv173hx5pg92nj130b2c4g6-signify-24.drv' failed
```

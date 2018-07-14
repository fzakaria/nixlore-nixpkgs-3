From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: fix darwin build
Date: Sat, 14 Jul 2018 19:37:15 +0000
Message-ID: <43526.c405045134@nixpkgs.nixlore.dev>
In-Reply-To: <43526@nixpkgs.nixlore.dev>
References: <43526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43526#issuecomment-405045134
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43526&attempt_id=1327b35e-e8cc-4905-a791-703c18e22e11)

Attempted: z3

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/572084yw3jim8qsqfvdxy9jmyvjd1vz0-z3-4.7.1-dev
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/572084yw3jim8qsqfvdxy9jmyvjd1vz0-z3-4.7.1-dev
checking for references to /build in /nix/store/572084yw3jim8qsqfvdxy9jmyvjd1vz0-z3-4.7.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/ah5b6pr24gpiqvas4rvmq686anwhbm17-z3-4.7.1-python
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ah5b6pr24gpiqvas4rvmq686anwhbm17-z3-4.7.1-python/lib
patching script interpreter paths in /nix/store/ah5b6pr24gpiqvas4rvmq686anwhbm17-z3-4.7.1-python
checking for references to /build in /nix/store/ah5b6pr24gpiqvas4rvmq686anwhbm17-z3-4.7.1-python...
/nix/store/rw72vwhjnpjvcq5z8rrzwagqgpn99jxf-z3-4.7.1
```

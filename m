From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [18.03] PostgreSQL 10.5, 9.6.10, 9.5.14, 9.4.19 & 9.3.24 updates
Date: Thu, 16 Aug 2018 20:49:03 +0000
Message-ID: <45147.c413680055@nixpkgs.nixlore.dev>
In-Reply-To: <45147@nixpkgs.nixlore.dev>
References: <45147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45147#issuecomment-413680055
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45147&attempt_id=fd5d25b0-788b-4027-a899-a3025bf2d06e)

Attempted: postgresql100, postgresql93, postgresql94, postgresql95, postgresql96

Partial log (click to expand)
```
/nix/store/5f08rhph9z861baqamplvlic8xfknz0m-postgresql-9.6.10/lib/pgxs/config/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/k5n19ccijsqdi5dwgblcck8x6b7ymlml-bash-4.4-p12/bin/sh"
/nix/store/5f08rhph9z861baqamplvlic8xfknz0m-postgresql-9.6.10/lib/pgxs/config/missing: interpreter directive changed from " /bin/sh" to "/nix/store/k5n19ccijsqdi5dwgblcck8x6b7ymlml-bash-4.4-p12/bin/sh"
strip is /nix/store/q4mjflkrrpvajlawjngyr0d1bhpyb5ij-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/aii7il84lzpfjzpp50dw5ps35gl0vd0s-postgresql-9.6.10-lib/lib
patching script interpreter paths in /nix/store/aii7il84lzpfjzpp50dw5ps35gl0vd0s-postgresql-9.6.10-lib
strip is /nix/store/q4mjflkrrpvajlawjngyr0d1bhpyb5ij-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/sgmsb9x3fxp8523w87izlsc8xrqj4c0r-postgresql-9.6.10-doc
gzipping man pages under /nix/store/sqffccwq5gjvdyjfxjyiqqx6mlkq5n0h-postgresql-9.6.10-man/share/man/
strip is /nix/store/q4mjflkrrpvajlawjngyr0d1bhpyb5ij-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/sqffccwq5gjvdyjfxjyiqqx6mlkq5n0h-postgresql-9.6.10-man
```

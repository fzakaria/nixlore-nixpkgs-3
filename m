From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] PostgreSQL 10.5, 9.6.10, 9.5.14, 9.4.19 & 9.3.24 updates.
Date: Thu, 16 Aug 2018 20:36:48 +0000
Message-ID: <45146.c413676685@nixpkgs.nixlore.dev>
In-Reply-To: <45146@nixpkgs.nixlore.dev>
References: <45146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45146#issuecomment-413676685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45146&attempt_id=021f4f0e-3b82-40d4-88cf-28acd86a09b1)

Attempted: postgresql100, postgresql93, postgresql94, postgresql95, postgresql96

Partial log (click to expand)
```
/nix/store/pccaagnckcd5vxcxswdmlwyw11g2ilm4-postgresql-9.6.10/lib/pgxs/config/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/sh"
/nix/store/pccaagnckcd5vxcxswdmlwyw11g2ilm4-postgresql-9.6.10/lib/pgxs/config/missing: interpreter directive changed from " /bin/sh" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/sh"
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qlx3yr2jgrrv7g73dy8zszjf2y8llghh-postgresql-9.6.10-lib/lib
patching script interpreter paths in /nix/store/qlx3yr2jgrrv7g73dy8zszjf2y8llghh-postgresql-9.6.10-lib
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/yg4m27gx0sz0kpvjr06rnp17cazx1yll-postgresql-9.6.10-doc
gzipping man pages under /nix/store/vwivbb87zjrfj9wmlvcn6a26jcsdrq0n-postgresql-9.6.10-man/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/vwivbb87zjrfj9wmlvcn6a26jcsdrq0n-postgresql-9.6.10-man
```

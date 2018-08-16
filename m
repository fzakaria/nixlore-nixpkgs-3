From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timescaledb: 0.10.1 -> 0.11.0
Date: Thu, 16 Aug 2018 18:50:36 +0000
Message-ID: <45132.c413648045@nixpkgs.nixlore.dev>
In-Reply-To: <45132@nixpkgs.nixlore.dev>
References: <45132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45132#issuecomment-413648045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45132&attempt_id=39774e94-9aa6-4b82-9929-e6561bb0d0f4)

Attempted: timescaledb

Partial log (click to expand)
```
-- Installing: /nix/store/f0y5xfhqabkm6bnqqv1wqla00gfljyay-timescaledb-0.11.0/lib/timescaledb.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f0y5xfhqabkm6bnqqv1wqla00gfljyay-timescaledb-0.11.0
shrinking /nix/store/f0y5xfhqabkm6bnqqv1wqla00gfljyay-timescaledb-0.11.0/lib/timescaledb-0.11.0.so
shrinking /nix/store/f0y5xfhqabkm6bnqqv1wqla00gfljyay-timescaledb-0.11.0/lib/timescaledb.so
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f0y5xfhqabkm6bnqqv1wqla00gfljyay-timescaledb-0.11.0/lib  /nix/store/f0y5xfhqabkm6bnqqv1wqla00gfljyay-timescaledb-0.11.0/bin
patching script interpreter paths in /nix/store/f0y5xfhqabkm6bnqqv1wqla00gfljyay-timescaledb-0.11.0
checking for references to /build in /nix/store/f0y5xfhqabkm6bnqqv1wqla00gfljyay-timescaledb-0.11.0...
/nix/store/f0y5xfhqabkm6bnqqv1wqla00gfljyay-timescaledb-0.11.0
```

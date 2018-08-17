From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgbouncer: 1.8.1 -> 1.9.0
Date: Fri, 17 Aug 2018 02:32:00 +0000
Message-ID: <45168.c413739942@nixpkgs.nixlore.dev>
In-Reply-To: <45168@nixpkgs.nixlore.dev>
References: <45168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45168#issuecomment-413739942
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45168&attempt_id=183d4d62-3d33-4aa9-ade7-fdb4021914d4)

Attempted: pgbouncer

Partial log (click to expand)
```
     INSTALL  doc/pgbouncer.5 /nix/store/gd1giycp587fazd29sa5v99dvwhqbsz7-pgbouncer-1.9.0/share/man/man5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gd1giycp587fazd29sa5v99dvwhqbsz7-pgbouncer-1.9.0
shrinking /nix/store/gd1giycp587fazd29sa5v99dvwhqbsz7-pgbouncer-1.9.0/bin/pgbouncer
gzipping man pages under /nix/store/gd1giycp587fazd29sa5v99dvwhqbsz7-pgbouncer-1.9.0/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gd1giycp587fazd29sa5v99dvwhqbsz7-pgbouncer-1.9.0/bin
patching script interpreter paths in /nix/store/gd1giycp587fazd29sa5v99dvwhqbsz7-pgbouncer-1.9.0
checking for references to /build in /nix/store/gd1giycp587fazd29sa5v99dvwhqbsz7-pgbouncer-1.9.0...
/nix/store/gd1giycp587fazd29sa5v99dvwhqbsz7-pgbouncer-1.9.0
```

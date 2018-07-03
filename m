From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timescaledb: 0.9.2 -> 0.10.0
Date: Tue, 03 Jul 2018 21:49:02 +0000
Message-ID: <42947.c402301914@nixpkgs.nixlore.dev>
In-Reply-To: <42947@nixpkgs.nixlore.dev>
References: <42947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42947#issuecomment-402301914
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42947&attempt_id=25c4c983-8558-4117-830d-399172f1d6da)

Attempted: timescaledb

Partial log (click to expand)
```
-- Installing: /nix/store/sv9qspk21icjj0dwxbxk3bw2ajiri0q9-timescaledb-0.10.0/lib/timescaledb.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sv9qspk21icjj0dwxbxk3bw2ajiri0q9-timescaledb-0.10.0
shrinking /nix/store/sv9qspk21icjj0dwxbxk3bw2ajiri0q9-timescaledb-0.10.0/lib/timescaledb.so
shrinking /nix/store/sv9qspk21icjj0dwxbxk3bw2ajiri0q9-timescaledb-0.10.0/lib/timescaledb-0.10.0.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sv9qspk21icjj0dwxbxk3bw2ajiri0q9-timescaledb-0.10.0/lib
patching script interpreter paths in /nix/store/sv9qspk21icjj0dwxbxk3bw2ajiri0q9-timescaledb-0.10.0
checking for references to /build in /nix/store/sv9qspk21icjj0dwxbxk3bw2ajiri0q9-timescaledb-0.10.0...
/nix/store/sv9qspk21icjj0dwxbxk3bw2ajiri0q9-timescaledb-0.10.0
```

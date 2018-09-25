From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alembic: 1.7.8 -> 1.7.9
Date: Tue, 25 Sep 2018 15:13:05 +0000
Message-ID: <47333.c424384380@nixpkgs.nixlore.dev>
In-Reply-To: <47333@nixpkgs.nixlore.dev>
References: <47333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47333#issuecomment-424384380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47333&attempt_id=4f64eae2-42f6-4d32-b584-c1cec07733e7)

Attempted: alembic

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/s5frmmwz7sl76cnhmirwknms6adv82i7-alembic-1.7.9
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/s5frmmwz7sl76cnhmirwknms6adv82i7-alembic-1.7.9
checking for references to /build in /nix/store/s5frmmwz7sl76cnhmirwknms6adv82i7-alembic-1.7.9...
shrinking RPATHs of ELF executables and libraries in /nix/store/8p8vg61wqb1914ly8xr933i74jgf5jdg-alembic-1.7.9-lib
shrinking /nix/store/8p8vg61wqb1914ly8xr933i74jgf5jdg-alembic-1.7.9-lib/lib/libAlembic.so.1.7.9
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8p8vg61wqb1914ly8xr933i74jgf5jdg-alembic-1.7.9-lib/lib
patching script interpreter paths in /nix/store/8p8vg61wqb1914ly8xr933i74jgf5jdg-alembic-1.7.9-lib
checking for references to /build in /nix/store/8p8vg61wqb1914ly8xr933i74jgf5jdg-alembic-1.7.9-lib...
```

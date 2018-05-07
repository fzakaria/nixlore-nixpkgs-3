From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alembic: 1.7.7 -> 1.7.8
Date: Mon, 07 May 2018 13:35:26 +0000
Message-ID: <40124.c387066585@nixpkgs.nixlore.dev>
In-Reply-To: <40124@nixpkgs.nixlore.dev>
References: <40124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40124#issuecomment-387066585
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40124&attempt_id=b432123a-854c-4193-99d7-985565d38150)

Attempted: alembic

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/frn5bww7ydnkabdd9mmf2kkssj8fdhyc-alembic-1.7.8
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/frn5bww7ydnkabdd9mmf2kkssj8fdhyc-alembic-1.7.8
checking for references to /build in /nix/store/frn5bww7ydnkabdd9mmf2kkssj8fdhyc-alembic-1.7.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/82rqa3pf7p6932j74cqajzpc7dj16r0h-alembic-1.7.8-lib
shrinking /nix/store/82rqa3pf7p6932j74cqajzpc7dj16r0h-alembic-1.7.8-lib/lib/libAlembic.so.1.7.8
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/82rqa3pf7p6932j74cqajzpc7dj16r0h-alembic-1.7.8-lib/lib
patching script interpreter paths in /nix/store/82rqa3pf7p6932j74cqajzpc7dj16r0h-alembic-1.7.8-lib
checking for references to /build in /nix/store/82rqa3pf7p6932j74cqajzpc7dj16r0h-alembic-1.7.8-lib...
```

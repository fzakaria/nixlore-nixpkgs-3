From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5-threadsafe: 1.10.3 -> 1.10.4
Date: Thu, 15 Nov 2018 14:58:26 +0000
Message-ID: <50100.c439068807@nixpkgs.nixlore.dev>
In-Reply-To: <50100@nixpkgs.nixlore.dev>
References: <50100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50100#issuecomment-439068807
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50100&attempt_id=2009db0a-b851-4124-bd90-5c263cfb3395)

Attempted: alembic

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5kf13l6s8l5rmwb41llzwnnpv5il7h87-alembic-1.7.9
strip is /nix/store/cr415sky7bmrpyp63adqhaaslj83b15w-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5kf13l6s8l5rmwb41llzwnnpv5il7h87-alembic-1.7.9
checking for references to /build in /nix/store/5kf13l6s8l5rmwb41llzwnnpv5il7h87-alembic-1.7.9...
shrinking RPATHs of ELF executables and libraries in /nix/store/dib47ybjm7fhaalpgqpp009axjmgsilm-alembic-1.7.9-lib
shrinking /nix/store/dib47ybjm7fhaalpgqpp009axjmgsilm-alembic-1.7.9-lib/lib/libAlembic.so.1.7.9
strip is /nix/store/cr415sky7bmrpyp63adqhaaslj83b15w-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dib47ybjm7fhaalpgqpp009axjmgsilm-alembic-1.7.9-lib/lib
patching script interpreter paths in /nix/store/dib47ybjm7fhaalpgqpp009axjmgsilm-alembic-1.7.9-lib
checking for references to /build in /nix/store/dib47ybjm7fhaalpgqpp009axjmgsilm-alembic-1.7.9-lib...
```

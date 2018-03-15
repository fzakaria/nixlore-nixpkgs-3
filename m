From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgbouncer: 1.7.2 -> 1.8.1
Date: Thu, 15 Mar 2018 07:56:50 +0000
Message-ID: <37076.c373291273@nixpkgs.nixlore.dev>
In-Reply-To: <37076@nixpkgs.nixlore.dev>
References: <37076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37076#issuecomment-373291273
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37076&attempt_id=cd3c81dc-c005-4148-b332-cca3d6a37a45)

Attempted: pgbouncer

Partial log (click to expand)
```
     INSTALL  doc/pgbouncer.5 /nix/store/95l268sa6nk212m5q8yirlh4v4cfrkck-pgbouncer-1.8.1/share/man/man5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/95l268sa6nk212m5q8yirlh4v4cfrkck-pgbouncer-1.8.1
shrinking /nix/store/95l268sa6nk212m5q8yirlh4v4cfrkck-pgbouncer-1.8.1/bin/pgbouncer
gzipping man pages under /nix/store/95l268sa6nk212m5q8yirlh4v4cfrkck-pgbouncer-1.8.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/95l268sa6nk212m5q8yirlh4v4cfrkck-pgbouncer-1.8.1/bin
patching script interpreter paths in /nix/store/95l268sa6nk212m5q8yirlh4v4cfrkck-pgbouncer-1.8.1
checking for references to /build in /nix/store/95l268sa6nk212m5q8yirlh4v4cfrkck-pgbouncer-1.8.1...
/nix/store/95l268sa6nk212m5q8yirlh4v4cfrkck-pgbouncer-1.8.1
```

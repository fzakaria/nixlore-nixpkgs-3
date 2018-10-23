From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg_repack: 1.4.3 -> 1.4.4
Date: Tue, 23 Oct 2018 22:28:37 +0000
Message-ID: <48925.c432444849@nixpkgs.nixlore.dev>
In-Reply-To: <48925@nixpkgs.nixlore.dev>
References: <48925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48925#issuecomment-432444849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48925&attempt_id=0f9321f5-eb87-465e-940a-6e292fa865ec)

Attempted: pg_repack

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xzxmzxqmml8wn02l66j674vn2vm1nry1-pg_repack-1.4.4
shrinking /nix/store/xzxmzxqmml8wn02l66j674vn2vm1nry1-pg_repack-1.4.4/lib/pg_repack.so
shrinking /nix/store/xzxmzxqmml8wn02l66j674vn2vm1nry1-pg_repack-1.4.4/bin/pg_repack
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xzxmzxqmml8wn02l66j674vn2vm1nry1-pg_repack-1.4.4/lib  /nix/store/xzxmzxqmml8wn02l66j674vn2vm1nry1-pg_repack-1.4.4/bin
patching script interpreter paths in /nix/store/xzxmzxqmml8wn02l66j674vn2vm1nry1-pg_repack-1.4.4
checking for references to /build in /nix/store/xzxmzxqmml8wn02l66j674vn2vm1nry1-pg_repack-1.4.4...
/nix/store/xzxmzxqmml8wn02l66j674vn2vm1nry1-pg_repack-1.4.4
```

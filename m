From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgroonga: 2.0.4 -> 2.0.5
Date: Fri, 20 Apr 2018 08:26:49 +0000
Message-ID: <39202.c383023750@nixpkgs.nixlore.dev>
In-Reply-To: <39202@nixpkgs.nixlore.dev>
References: <39202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39202#issuecomment-383023750
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39202&attempt_id=bc3968cd-94cb-4d2d-9ca3-515d98b7f2bc)

Attempted: pgroonga

Partial log (click to expand)
```
make[1]: Leaving directory '/build/pgroonga-2.0.5'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7xsk5zx5037p7sxlp4pa5fkq2f2w7v9i-pgroonga-2.0.5
shrinking /nix/store/7xsk5zx5037p7sxlp4pa5fkq2f2w7v9i-pgroonga-2.0.5/lib/pgroonga.so
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7xsk5zx5037p7sxlp4pa5fkq2f2w7v9i-pgroonga-2.0.5/lib  /nix/store/7xsk5zx5037p7sxlp4pa5fkq2f2w7v9i-pgroonga-2.0.5/bin
patching script interpreter paths in /nix/store/7xsk5zx5037p7sxlp4pa5fkq2f2w7v9i-pgroonga-2.0.5
checking for references to /build in /nix/store/7xsk5zx5037p7sxlp4pa5fkq2f2w7v9i-pgroonga-2.0.5...
/nix/store/7xsk5zx5037p7sxlp4pa5fkq2f2w7v9i-pgroonga-2.0.5
```

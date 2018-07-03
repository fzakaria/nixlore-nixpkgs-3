From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timescaledb: 0.9.2 -> 0.10.0
Date: Tue, 03 Jul 2018 21:49:36 +0000
Message-ID: <42947.c402302031@nixpkgs.nixlore.dev>
In-Reply-To: <42947@nixpkgs.nixlore.dev>
References: <42947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42947#issuecomment-402302031
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42947&attempt_id=9adb2a01-9a99-4653-a72c-ccefb2722e5a)

Attempted: timescaledb

Partial log (click to expand)
```
-- Installing: /nix/store/a2xgm8f82a4q6fphp9bgf4b3wnjs1nj5-timescaledb-0.10.0/lib/timescaledb.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a2xgm8f82a4q6fphp9bgf4b3wnjs1nj5-timescaledb-0.10.0
shrinking /nix/store/a2xgm8f82a4q6fphp9bgf4b3wnjs1nj5-timescaledb-0.10.0/lib/timescaledb.so
shrinking /nix/store/a2xgm8f82a4q6fphp9bgf4b3wnjs1nj5-timescaledb-0.10.0/lib/timescaledb-0.10.0.so
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a2xgm8f82a4q6fphp9bgf4b3wnjs1nj5-timescaledb-0.10.0/lib
patching script interpreter paths in /nix/store/a2xgm8f82a4q6fphp9bgf4b3wnjs1nj5-timescaledb-0.10.0
checking for references to /build in /nix/store/a2xgm8f82a4q6fphp9bgf4b3wnjs1nj5-timescaledb-0.10.0...
/nix/store/a2xgm8f82a4q6fphp9bgf4b3wnjs1nj5-timescaledb-0.10.0
```

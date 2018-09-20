From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzzFull: 1.8.8 -> 1.9.0
Date: Thu, 20 Sep 2018 23:19:01 +0000
Message-ID: <47046.c423364622@nixpkgs.nixlore.dev>
In-Reply-To: <47046@nixpkgs.nixlore.dev>
References: <47046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47046#issuecomment-423364622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47046&attempt_id=29e6d0ff-45a1-44c5-9a72-89ef6841365d)

Attempted: harfbuzzFull

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/2kqakx5zjx0ybarjy5jr59mgkgjdxvc3-harfbuzz-icu-1.9.0-dev
shrinking /nix/store/2kqakx5zjx0ybarjy5jr59mgkgjdxvc3-harfbuzz-icu-1.9.0-dev/bin/hb-ot-shape-closure
shrinking /nix/store/2kqakx5zjx0ybarjy5jr59mgkgjdxvc3-harfbuzz-icu-1.9.0-dev/bin/hb-subset
shrinking /nix/store/2kqakx5zjx0ybarjy5jr59mgkgjdxvc3-harfbuzz-icu-1.9.0-dev/bin/hb-shape
shrinking /nix/store/2kqakx5zjx0ybarjy5jr59mgkgjdxvc3-harfbuzz-icu-1.9.0-dev/bin/hb-view
strip is /nix/store/842p712rvbhidp5bzvd5q9dkjpxrnhid-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2kqakx5zjx0ybarjy5jr59mgkgjdxvc3-harfbuzz-icu-1.9.0-dev/lib  /nix/store/2kqakx5zjx0ybarjy5jr59mgkgjdxvc3-harfbuzz-icu-1.9.0-dev/bin
patching script interpreter paths in /nix/store/2kqakx5zjx0ybarjy5jr59mgkgjdxvc3-harfbuzz-icu-1.9.0-dev
checking for references to /build in /nix/store/2kqakx5zjx0ybarjy5jr59mgkgjdxvc3-harfbuzz-icu-1.9.0-dev...
/nix/store/fkl9g8gm6870wg11hd9ma90qdz9iqx00-harfbuzz-icu-1.9.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ephemeralpg: 2.2 -> 2.5
Date: Sun, 08 Jul 2018 11:17:01 +0000
Message-ID: <43207.c403280475@nixpkgs.nixlore.dev>
In-Reply-To: <43207@nixpkgs.nixlore.dev>
References: <43207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43207#issuecomment-403280475
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43207&attempt_id=e60b2fff-4556-401e-b740-6b5fcf9daff9)

Attempted: ephemeralpg

Partial log (click to expand)
```
moving /nix/store/s7zfs05ciq79m8rl8l1w76p47wlsk96b-ephemeralpg-2.5/man to /nix/store/s7zfs05ciq79m8rl8l1w76p47wlsk96b-ephemeralpg-2.5/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/s7zfs05ciq79m8rl8l1w76p47wlsk96b-ephemeralpg-2.5
shrinking /nix/store/s7zfs05ciq79m8rl8l1w76p47wlsk96b-ephemeralpg-2.5/bin/getsocket
gzipping man pages under /nix/store/s7zfs05ciq79m8rl8l1w76p47wlsk96b-ephemeralpg-2.5/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s7zfs05ciq79m8rl8l1w76p47wlsk96b-ephemeralpg-2.5/bin
patching script interpreter paths in /nix/store/s7zfs05ciq79m8rl8l1w76p47wlsk96b-ephemeralpg-2.5
/nix/store/s7zfs05ciq79m8rl8l1w76p47wlsk96b-ephemeralpg-2.5/bin/.pg_tmp-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/s7zfs05ciq79m8rl8l1w76p47wlsk96b-ephemeralpg-2.5...
/nix/store/s7zfs05ciq79m8rl8l1w76p47wlsk96b-ephemeralpg-2.5
```

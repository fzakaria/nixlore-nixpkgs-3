From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg_cron: 1.0.2 -> 1.1.2
Date: Sun, 14 Oct 2018 04:51:34 +0000
Message-ID: <48375.c429596547@nixpkgs.nixlore.dev>
In-Reply-To: <48375@nixpkgs.nixlore.dev>
References: <48375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48375#issuecomment-429596547
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48375&attempt_id=f3ccff12-8d07-47e1-9f91-dfb9e43de41b)

Attempted: pg_cron

Partial log (click to expand)
```
cat pg_cron.sql pg_cron--0.1--1.0.sql > pg_cron--1.0.sql
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/94sxxahy36pafsc9fcrkxjbx9yqwl0f8-pg_cron-1.1.2
shrinking /nix/store/94sxxahy36pafsc9fcrkxjbx9yqwl0f8-pg_cron-1.1.2/lib/pg_cron.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/94sxxahy36pafsc9fcrkxjbx9yqwl0f8-pg_cron-1.1.2/lib
patching script interpreter paths in /nix/store/94sxxahy36pafsc9fcrkxjbx9yqwl0f8-pg_cron-1.1.2
checking for references to /build in /nix/store/94sxxahy36pafsc9fcrkxjbx9yqwl0f8-pg_cron-1.1.2...
/nix/store/94sxxahy36pafsc9fcrkxjbx9yqwl0f8-pg_cron-1.1.2
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg_cron: 1.0.2 -> 1.1.2
Date: Sun, 14 Oct 2018 04:51:29 +0000
Message-ID: <48375.c429596543@nixpkgs.nixlore.dev>
In-Reply-To: <48375@nixpkgs.nixlore.dev>
References: <48375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48375#issuecomment-429596543
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48375&attempt_id=37a93332-3a57-4d78-a62f-a62b264adbec)

Attempted: pg_cron

Partial log (click to expand)
```
cat pg_cron.sql pg_cron--0.1--1.0.sql > pg_cron--1.0.sql
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mw5kjcbwfd656y80mnxlg8r9vvl5jz3a-pg_cron-1.1.2
shrinking /nix/store/mw5kjcbwfd656y80mnxlg8r9vvl5jz3a-pg_cron-1.1.2/lib/pg_cron.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mw5kjcbwfd656y80mnxlg8r9vvl5jz3a-pg_cron-1.1.2/lib
patching script interpreter paths in /nix/store/mw5kjcbwfd656y80mnxlg8r9vvl5jz3a-pg_cron-1.1.2
checking for references to /build in /nix/store/mw5kjcbwfd656y80mnxlg8r9vvl5jz3a-pg_cron-1.1.2...
/nix/store/mw5kjcbwfd656y80mnxlg8r9vvl5jz3a-pg_cron-1.1.2
```

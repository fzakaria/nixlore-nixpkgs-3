From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.14.1 -> 1.15
Date: Tue, 19 Jun 2018 19:28:23 +0000
Message-ID: <42263.c398517058@nixpkgs.nixlore.dev>
In-Reply-To: <42263@nixpkgs.nixlore.dev>
References: <42263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42263#issuecomment-398517058
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42263&attempt_id=acddbcd6-57e5-4f4a-b95b-1b257751868b)

Attempted: gdbm

Partial log (click to expand)
```
shrinking /nix/store/b53lvkixz2rlb8whd1dz3mvh4bscq1n9-gdbm-1.15/bin/gdbm_load
shrinking /nix/store/b53lvkixz2rlb8whd1dz3mvh4bscq1n9-gdbm-1.15/bin/gdbmtool
shrinking /nix/store/b53lvkixz2rlb8whd1dz3mvh4bscq1n9-gdbm-1.15/lib/libgdbm_compat.so.4.0.0
shrinking /nix/store/b53lvkixz2rlb8whd1dz3mvh4bscq1n9-gdbm-1.15/lib/libgdbm.so.6.0.0
gzipping man pages under /nix/store/b53lvkixz2rlb8whd1dz3mvh4bscq1n9-gdbm-1.15/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b53lvkixz2rlb8whd1dz3mvh4bscq1n9-gdbm-1.15/lib  /nix/store/b53lvkixz2rlb8whd1dz3mvh4bscq1n9-gdbm-1.15/bin
patching script interpreter paths in /nix/store/b53lvkixz2rlb8whd1dz3mvh4bscq1n9-gdbm-1.15
checking for references to /build in /nix/store/b53lvkixz2rlb8whd1dz3mvh4bscq1n9-gdbm-1.15...
/nix/store/b53lvkixz2rlb8whd1dz3mvh4bscq1n9-gdbm-1.15
```

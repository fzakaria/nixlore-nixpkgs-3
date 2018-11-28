From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcheck: init at 1.2
Date: Wed, 28 Nov 2018 14:42:39 +0000
Message-ID: <51164.c442470502@nixpkgs.nixlore.dev>
In-Reply-To: <51164@nixpkgs.nixlore.dev>
References: <51164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51164#issuecomment-442470502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51164&attempt_id=cd961c47-75e5-4c77-8dbb-cee9a952cb05)

Attempted: sqlcheck

Partial log (click to expand)
```
-- Installing: /nix/store/jh4rlxk4d5a99ab4x25bq3gd901zffp7-sqlcheck-1.2/lib/pkgconfig/gflags.pc
-- Installing: /nix/store/jh4rlxk4d5a99ab4x25bq3gd901zffp7-sqlcheck-1.2/bin/sqlcheck
-- Installing: /nix/store/jh4rlxk4d5a99ab4x25bq3gd901zffp7-sqlcheck-1.2/bin/libsqlcheck_library.a
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jh4rlxk4d5a99ab4x25bq3gd901zffp7-sqlcheck-1.2
shrinking /nix/store/jh4rlxk4d5a99ab4x25bq3gd901zffp7-sqlcheck-1.2/bin/sqlcheck
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jh4rlxk4d5a99ab4x25bq3gd901zffp7-sqlcheck-1.2/lib  /nix/store/jh4rlxk4d5a99ab4x25bq3gd901zffp7-sqlcheck-1.2/bin
patching script interpreter paths in /nix/store/jh4rlxk4d5a99ab4x25bq3gd901zffp7-sqlcheck-1.2
checking for references to /build in /nix/store/jh4rlxk4d5a99ab4x25bq3gd901zffp7-sqlcheck-1.2...
```

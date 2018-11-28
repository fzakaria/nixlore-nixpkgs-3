From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcheck: init at 1.2
Date: Wed, 28 Nov 2018 14:43:04 +0000
Message-ID: <51164.c442470655@nixpkgs.nixlore.dev>
In-Reply-To: <51164@nixpkgs.nixlore.dev>
References: <51164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51164#issuecomment-442470655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51164&attempt_id=f960ec89-47ad-49fd-849c-75247ae36065)

Attempted: sqlcheck

Partial log (click to expand)
```
-- Installing: /nix/store/mnccpqkk8hjyz3aqaqjsgkzksbzblnjy-sqlcheck-1.2/lib/pkgconfig/gflags.pc
-- Installing: /nix/store/mnccpqkk8hjyz3aqaqjsgkzksbzblnjy-sqlcheck-1.2/bin/sqlcheck
-- Installing: /nix/store/mnccpqkk8hjyz3aqaqjsgkzksbzblnjy-sqlcheck-1.2/bin/libsqlcheck_library.a
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mnccpqkk8hjyz3aqaqjsgkzksbzblnjy-sqlcheck-1.2
shrinking /nix/store/mnccpqkk8hjyz3aqaqjsgkzksbzblnjy-sqlcheck-1.2/bin/sqlcheck
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mnccpqkk8hjyz3aqaqjsgkzksbzblnjy-sqlcheck-1.2/lib  /nix/store/mnccpqkk8hjyz3aqaqjsgkzksbzblnjy-sqlcheck-1.2/bin
patching script interpreter paths in /nix/store/mnccpqkk8hjyz3aqaqjsgkzksbzblnjy-sqlcheck-1.2
checking for references to /build in /nix/store/mnccpqkk8hjyz3aqaqjsgkzksbzblnjy-sqlcheck-1.2...
```

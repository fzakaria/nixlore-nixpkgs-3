From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcheck: init at 1.2
Date: Wed, 28 Nov 2018 15:17:42 +0000
Message-ID: <51164.c442483456@nixpkgs.nixlore.dev>
In-Reply-To: <51164@nixpkgs.nixlore.dev>
References: <51164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51164#issuecomment-442483456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51164&attempt_id=eb487f31-8a29-4364-97fd-2c12d2bee017)

Attempted: sqlcheck

Partial log (click to expand)
```
[100%] Built target test_suite
Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/9s7xni9mnl3spxj4j1bs327r2il46fxx-sqlcheck-1.2/lib/pkgconfig/gflags.pc
-- Installing: /nix/store/9s7xni9mnl3spxj4j1bs327r2il46fxx-sqlcheck-1.2/bin/sqlcheck
-- Installing: /nix/store/9s7xni9mnl3spxj4j1bs327r2il46fxx-sqlcheck-1.2/bin/libsqlcheck_library.a
post-installation fixup
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9s7xni9mnl3spxj4j1bs327r2il46fxx-sqlcheck-1.2/lib  /nix/store/9s7xni9mnl3spxj4j1bs327r2il46fxx-sqlcheck-1.2/bin
patching script interpreter paths in /nix/store/9s7xni9mnl3spxj4j1bs327r2il46fxx-sqlcheck-1.2
```

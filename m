From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.3.10 -> 3.3.11
Date: Thu, 28 Jun 2018 08:52:44 +0000
Message-ID: <42717.c400962371@nixpkgs.nixlore.dev>
In-Reply-To: <42717@nixpkgs.nixlore.dev>
References: <42717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42717#issuecomment-400962371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42717&attempt_id=fb8cb9b8-c796-4db3-81f7-c3b928a15001)

Attempted: arangodb

Partial log (click to expand)
```
shrinking /nix/store/wri11qgp6rc5f945bclik90r66f0pnbj-arangodb-3.3.11/bin/arangoexport
shrinking /nix/store/wri11qgp6rc5f945bclik90r66f0pnbj-arangodb-3.3.11/bin/arangodump
shrinking /nix/store/wri11qgp6rc5f945bclik90r66f0pnbj-arangodb-3.3.11/bin/arangobench
gzipping man pages under /nix/store/wri11qgp6rc5f945bclik90r66f0pnbj-arangodb-3.3.11/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wri11qgp6rc5f945bclik90r66f0pnbj-arangodb-3.3.11/bin  /nix/store/wri11qgp6rc5f945bclik90r66f0pnbj-arangodb-3.3.11/sbin
patching script interpreter paths in /nix/store/wri11qgp6rc5f945bclik90r66f0pnbj-arangodb-3.3.11
checking for references to /build in /nix/store/wri11qgp6rc5f945bclik90r66f0pnbj-arangodb-3.3.11...
moving /nix/store/wri11qgp6rc5f945bclik90r66f0pnbj-arangodb-3.3.11/sbin/* to /nix/store/wri11qgp6rc5f945bclik90r66f0pnbj-arangodb-3.3.11/bin
/nix/store/wri11qgp6rc5f945bclik90r66f0pnbj-arangodb-3.3.11
```

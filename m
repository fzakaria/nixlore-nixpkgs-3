From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: disable parallel building on Darwin
Date: Wed, 28 Nov 2018 00:43:00 +0000
Message-ID: <51142.c442274565@nixpkgs.nixlore.dev>
In-Reply-To: <51142@nixpkgs.nixlore.dev>
References: <51142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51142#issuecomment-442274565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51142&attempt_id=1f73b4d6-05f8-47c3-97d4-263f4f9a6a35)

Attempted: postgresql

Partial log (click to expand)
```
/nix/store/8r3dksphwlkikhvxsmmkmsv6xmp56n08-postgresql-9.6.10/lib/pgxs/config/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/sv35yjk452mggg76bz94nppibj96a66h-bash-4.4-p23/bin/sh"
/nix/store/8r3dksphwlkikhvxsmmkmsv6xmp56n08-postgresql-9.6.10/lib/pgxs/config/missing: interpreter directive changed from " /bin/sh" to "/nix/store/sv35yjk452mggg76bz94nppibj96a66h-bash-4.4-p23/bin/sh"
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lnschwdri2br3s18hp8xinvwwbc5zwc8-postgresql-9.6.10-lib/lib
patching script interpreter paths in /nix/store/lnschwdri2br3s18hp8xinvwwbc5zwc8-postgresql-9.6.10-lib
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/1c9kmqz39pqm9vsfppg7j6db2cvsyr9x-postgresql-9.6.10-doc
gzipping man pages under /nix/store/rsly1m8w2c9ysf5xxy184lmzhp4d0zms-postgresql-9.6.10-man/share/man/
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/rsly1m8w2c9ysf5xxy184lmzhp4d0zms-postgresql-9.6.10-man
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hledger: build correctly on darwin
Date: Wed, 07 Feb 2018 02:00:41 +0000
Message-ID: <34646.c363630653@nixpkgs.nixlore.dev>
In-Reply-To: <34646@nixpkgs.nixlore.dev>
References: <34646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34646#issuecomment-363630653
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34646&attempt_id=49ee9f1f-816f-4636-8694-d0e62b29aa8c)

Partial log (click to expand)
```
gzipping man pages under /nix/store/b7bvlsgsi05id22ik02nmzrs51ywirv1-hledger-1.5/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b7bvlsgsi05id22ik02nmzrs51ywirv1-hledger-1.5/lib  /nix/store/b7bvlsgsi05id22ik02nmzrs51ywirv1-hledger-1.5/bin 
patching script interpreter paths in /nix/store/b7bvlsgsi05id22ik02nmzrs51ywirv1-hledger-1.5
checking for references to /tmp/nix-build-hledger-1.5.drv-0 in /nix/store/b7bvlsgsi05id22ik02nmzrs51ywirv1-hledger-1.5...
shrinking RPATHs of ELF executables and libraries in /nix/store/dhfdawxrmivb4svb508al6cflkw2v0cx-hledger-1.5-data
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/dhfdawxrmivb4svb508al6cflkw2v0cx-hledger-1.5-data
checking for references to /tmp/nix-build-hledger-1.5.drv-0 in /nix/store/dhfdawxrmivb4svb508al6cflkw2v0cx-hledger-1.5-data...
/nix/store/b7bvlsgsi05id22ik02nmzrs51ywirv1-hledger-1.5
```

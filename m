From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runelite: init at 1.6.0
Date: Mon, 23 Jul 2018 16:20:27 +0000
Message-ID: <43596.c407116344@nixpkgs.nixlore.dev>
In-Reply-To: <43596@nixpkgs.nixlore.dev>
References: <43596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43596#issuecomment-407116344
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43596&attempt_id=fcf3b15c-f6a0-458a-baea-352e9379817d)

Attempted: runelite

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4khmqqpbfm7j5ziv97m6jr2c930kzv7b-runelite-1.6.0
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4khmqqpbfm7j5ziv97m6jr2c930kzv7b-runelite-1.6.0/bin
patching script interpreter paths in /nix/store/4khmqqpbfm7j5ziv97m6jr2c930kzv7b-runelite-1.6.0
checking for references to /build in /nix/store/4khmqqpbfm7j5ziv97m6jr2c930kzv7b-runelite-1.6.0...
/nix/store/4khmqqpbfm7j5ziv97m6jr2c930kzv7b-runelite-1.6.0
```

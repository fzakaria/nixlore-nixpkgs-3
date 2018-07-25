From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] urbit: 0.4.5 -> 0.6.0
Date: Wed, 25 Jul 2018 17:26:20 +0000
Message-ID: <43799.c407832731@nixpkgs.nixlore.dev>
In-Reply-To: <43799@nixpkgs.nixlore.dev>
References: <43799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43799#issuecomment-407832731
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43799&attempt_id=cb0a5105-a798-4fb8-9911-ead7aee4a44c)

Attempted: urbit

Partial log (click to expand)
```
Installing softfloat_types.h to /nix/store/8x8sh2xs9jzwwgjf2vqmdijricry18if-urbit-0.6.0/include/softfloat3
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8x8sh2xs9jzwwgjf2vqmdijricry18if-urbit-0.6.0
shrinking /nix/store/8x8sh2xs9jzwwgjf2vqmdijricry18if-urbit-0.6.0/bin/urbit
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8x8sh2xs9jzwwgjf2vqmdijricry18if-urbit-0.6.0/lib  /nix/store/8x8sh2xs9jzwwgjf2vqmdijricry18if-urbit-0.6.0/bin
patching script interpreter paths in /nix/store/8x8sh2xs9jzwwgjf2vqmdijricry18if-urbit-0.6.0
checking for references to /build in /nix/store/8x8sh2xs9jzwwgjf2vqmdijricry18if-urbit-0.6.0...
/nix/store/8x8sh2xs9jzwwgjf2vqmdijricry18if-urbit-0.6.0
```

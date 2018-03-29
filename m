From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yakuake: 3.0.4 -> 3.0.5
Date: Thu, 29 Mar 2018 14:23:19 +0000
Message-ID: <38039.c377251451@nixpkgs.nixlore.dev>
In-Reply-To: <38039@nixpkgs.nixlore.dev>
References: <38039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38039#issuecomment-377251451
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38039&attempt_id=0a3d8359-8bff-40b3-8dad-098d2fb45677)

Attempted: yakuake

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/8ynmx32jvp39xw8x1n6spjxn7acamcys-yakuake-3.0.5/bin/yakuake
shrinking RPATHs of ELF executables and libraries in /nix/store/8ynmx32jvp39xw8x1n6spjxn7acamcys-yakuake-3.0.5
shrinking /nix/store/8ynmx32jvp39xw8x1n6spjxn7acamcys-yakuake-3.0.5/bin/.yakuake-wrapped
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8ynmx32jvp39xw8x1n6spjxn7acamcys-yakuake-3.0.5/bin
patching script interpreter paths in /nix/store/8ynmx32jvp39xw8x1n6spjxn7acamcys-yakuake-3.0.5
checking for references to /tmp/nix-build-yakuake-3.0.5.drv-0 in /nix/store/8ynmx32jvp39xw8x1n6spjxn7acamcys-yakuake-3.0.5...
postPatchMkspecs
postPatchMkspecs
```

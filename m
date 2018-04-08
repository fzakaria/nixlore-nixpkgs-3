From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confclerk: 0.6.1 -> 0.6.4
Date: Sun, 08 Apr 2018 01:31:00 +0000
Message-ID: <38584.c379511643@nixpkgs.nixlore.dev>
In-Reply-To: <38584@nixpkgs.nixlore.dev>
References: <38584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38584#issuecomment-379511643
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38584&attempt_id=857a7cad-c6c7-47de-a58c-95827968f036)

Attempted: confclerk

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f4s0mqf8y87jshc71g6jfz8brw75h50q-confclerk-0.6.4
shrinking /nix/store/f4s0mqf8y87jshc71g6jfz8brw75h50q-confclerk-0.6.4/bin/confclerk
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f4s0mqf8y87jshc71g6jfz8brw75h50q-confclerk-0.6.4/bin
patching script interpreter paths in /nix/store/f4s0mqf8y87jshc71g6jfz8brw75h50q-confclerk-0.6.4
checking for references to /build in /nix/store/f4s0mqf8y87jshc71g6jfz8brw75h50q-confclerk-0.6.4...
/nix/store/f4s0mqf8y87jshc71g6jfz8brw75h50q-confclerk-0.6.4
```

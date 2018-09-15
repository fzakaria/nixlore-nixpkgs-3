From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joker: 0.9.5 -> 0.9.7
Date: Sat, 15 Sep 2018 00:03:55 +0000
Message-ID: <46673.c421513889@nixpkgs.nixlore.dev>
In-Reply-To: <46673@nixpkgs.nixlore.dev>
References: <46673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46673#issuecomment-421513889
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46673&attempt_id=0741e1a4-da43-472d-bb94-9e268890f772)

Attempted: joker

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bry0dwx1zld4nrf9gmaj8186yk4k0hh4-joker-0.9.7-bin
shrinking /nix/store/bry0dwx1zld4nrf9gmaj8186yk4k0hh4-joker-0.9.7-bin/bin/joker
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bry0dwx1zld4nrf9gmaj8186yk4k0hh4-joker-0.9.7-bin/bin
patching script interpreter paths in /nix/store/bry0dwx1zld4nrf9gmaj8186yk4k0hh4-joker-0.9.7-bin
checking for references to /build in /nix/store/bry0dwx1zld4nrf9gmaj8186yk4k0hh4-joker-0.9.7-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/bry0dwx1zld4nrf9gmaj8186yk4k0hh4-joker-0.9.7-bin
```

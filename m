From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autospotting: init at unstable-2018-11-17
Date: Tue, 20 Nov 2018 19:16:30 +0000
Message-ID: <50313.c440397016@nixpkgs.nixlore.dev>
In-Reply-To: <50313@nixpkgs.nixlore.dev>
References: <50313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50313#issuecomment-440397016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50313&attempt_id=8ae1b441-f581-4a12-9925-c476df94aea7)

Attempted: autospotting

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z9fffa9ylrv5l6f3vhsl1js5sqg6am6y-AutoSpotting-unstable-2018-11-17-bin
shrinking /nix/store/z9fffa9ylrv5l6f3vhsl1js5sqg6am6y-AutoSpotting-unstable-2018-11-17-bin/bin/AutoSpotting
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z9fffa9ylrv5l6f3vhsl1js5sqg6am6y-AutoSpotting-unstable-2018-11-17-bin/bin
patching script interpreter paths in /nix/store/z9fffa9ylrv5l6f3vhsl1js5sqg6am6y-AutoSpotting-unstable-2018-11-17-bin
checking for references to /build in /nix/store/z9fffa9ylrv5l6f3vhsl1js5sqg6am6y-AutoSpotting-unstable-2018-11-17-bin...
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
/nix/store/z9fffa9ylrv5l6f3vhsl1js5sqg6am6y-AutoSpotting-unstable-2018-11-17-bin
```

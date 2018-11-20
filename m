From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autospotting: init at unstable-2018-11-17
Date: Tue, 20 Nov 2018 19:17:31 +0000
Message-ID: <50313.c440397362@nixpkgs.nixlore.dev>
In-Reply-To: <50313@nixpkgs.nixlore.dev>
References: <50313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50313#issuecomment-440397362
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50313&attempt_id=b4418538-7708-4aae-a982-ecc34feee7c2)

Attempted: autospotting

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/awr6zjpk3agifgc9bg05a5gp5i12pph7-AutoSpotting-unstable-2018-11-17-bin
shrinking /nix/store/awr6zjpk3agifgc9bg05a5gp5i12pph7-AutoSpotting-unstable-2018-11-17-bin/bin/AutoSpotting
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/awr6zjpk3agifgc9bg05a5gp5i12pph7-AutoSpotting-unstable-2018-11-17-bin/bin
patching script interpreter paths in /nix/store/awr6zjpk3agifgc9bg05a5gp5i12pph7-AutoSpotting-unstable-2018-11-17-bin
checking for references to /build in /nix/store/awr6zjpk3agifgc9bg05a5gp5i12pph7-AutoSpotting-unstable-2018-11-17-bin...
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
/nix/store/awr6zjpk3agifgc9bg05a5gp5i12pph7-AutoSpotting-unstable-2018-11-17-bin
```

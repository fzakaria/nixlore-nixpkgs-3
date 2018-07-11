From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shairport-sync: 3.1.7 -> 3.2
Date: Wed, 11 Jul 2018 05:21:18 +0000
Message-ID: <43323.c404048404@nixpkgs.nixlore.dev>
In-Reply-To: <43323@nixpkgs.nixlore.dev>
References: <43323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43323#issuecomment-404048404
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43323&attempt_id=31075fc9-8dc8-449f-b1dd-8e4e65920cbc)

Attempted: shairport-sync

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3r73n2ffql4h65d998k9lb1rvcx1qcrm-shairport-sync-3.2
shrinking /nix/store/3r73n2ffql4h65d998k9lb1rvcx1qcrm-shairport-sync-3.2/bin/shairport-sync
gzipping man pages under /nix/store/3r73n2ffql4h65d998k9lb1rvcx1qcrm-shairport-sync-3.2/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3r73n2ffql4h65d998k9lb1rvcx1qcrm-shairport-sync-3.2/bin
patching script interpreter paths in /nix/store/3r73n2ffql4h65d998k9lb1rvcx1qcrm-shairport-sync-3.2
checking for references to /build in /nix/store/3r73n2ffql4h65d998k9lb1rvcx1qcrm-shairport-sync-3.2...
/nix/store/3r73n2ffql4h65d998k9lb1rvcx1qcrm-shairport-sync-3.2
```

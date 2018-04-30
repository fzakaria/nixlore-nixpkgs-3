From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mwic: 0.7.4 -> 0.7.5
Date: Mon, 30 Apr 2018 21:53:20 +0000
Message-ID: <39759.c385540221@nixpkgs.nixlore.dev>
In-Reply-To: <39759@nixpkgs.nixlore.dev>
References: <39759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39759#issuecomment-385540221
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39759&attempt_id=24ae6467-47d0-4157-816e-77a0adc237cb)

Attempted: mwic

Partial log (click to expand)
```
install -p -D -m644 doc/mwic.1 /nix/store/3r91cbyw9xi6iy67l5nalznb7rkq1idq-mwic-0.7.5/share/man/man1/mwic.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3r91cbyw9xi6iy67l5nalznb7rkq1idq-mwic-0.7.5
gzipping man pages under /nix/store/3r91cbyw9xi6iy67l5nalznb7rkq1idq-mwic-0.7.5/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3r91cbyw9xi6iy67l5nalznb7rkq1idq-mwic-0.7.5/bin
patching script interpreter paths in /nix/store/3r91cbyw9xi6iy67l5nalznb7rkq1idq-mwic-0.7.5
/nix/store/3r91cbyw9xi6iy67l5nalznb7rkq1idq-mwic-0.7.5/bin/mwic: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/3r91cbyw9xi6iy67l5nalznb7rkq1idq-mwic-0.7.5...
/nix/store/3r91cbyw9xi6iy67l5nalznb7rkq1idq-mwic-0.7.5
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Repology fixes
Date: Sun, 18 Nov 2018 00:24:27 +0000
Message-ID: <50528.c439657751@nixpkgs.nixlore.dev>
In-Reply-To: <50528@nixpkgs.nixlore.dev>
References: <50528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50528#issuecomment-439657751
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50528&attempt_id=95c63096-e7a0-4714-a8ae-d0752ba38bd5)

Attempted: ario, createrepo_c, feedreader, fwts, librepo, libskk, libsolv, ostree

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1ssj4q3ic35wwr2pnlr431sy9iqw2rsi-ario-1.6
shrinking /nix/store/1ssj4q3ic35wwr2pnlr431sy9iqw2rsi-ario-1.6/bin/.ario-wrapped
shrinking /nix/store/1ssj4q3ic35wwr2pnlr431sy9iqw2rsi-ario-1.6/lib/ario/plugins/libmmkeys.so.0.0.0
shrinking /nix/store/1ssj4q3ic35wwr2pnlr431sy9iqw2rsi-ario-1.6/lib/ario/plugins/libradios.so.0.0.0
shrinking /nix/store/1ssj4q3ic35wwr2pnlr431sy9iqw2rsi-ario-1.6/lib/ario/plugins/libinformation.so.0.0.0
shrinking /nix/store/1ssj4q3ic35wwr2pnlr431sy9iqw2rsi-ario-1.6/lib/ario/plugins/libfilesystem.so.0.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1ssj4q3ic35wwr2pnlr431sy9iqw2rsi-ario-1.6/lib  /nix/store/1ssj4q3ic35wwr2pnlr431sy9iqw2rsi-ario-1.6/bin
patching script interpreter paths in /nix/store/1ssj4q3ic35wwr2pnlr431sy9iqw2rsi-ario-1.6
checking for references to /build in /nix/store/1ssj4q3ic35wwr2pnlr431sy9iqw2rsi-ario-1.6...
```

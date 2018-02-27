From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libabw: 0.1.1 -> 0.1.2
Date: Tue, 27 Feb 2018 05:24:16 +0000
Message-ID: <35753.c368751561@nixpkgs.nixlore.dev>
In-Reply-To: <35753@nixpkgs.nixlore.dev>
References: <35753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35753#issuecomment-368751561
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35753&attempt_id=6fa45b77-7d5f-4f4e-977a-e2bffd7d63ed)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/lrz26j93nhzbs8bmrixcdpjhwijgh4gs-libabw-0.1.2
shrinking /nix/store/lrz26j93nhzbs8bmrixcdpjhwijgh4gs-libabw-0.1.2/bin/abw2text
shrinking /nix/store/lrz26j93nhzbs8bmrixcdpjhwijgh4gs-libabw-0.1.2/bin/abw2html
shrinking /nix/store/lrz26j93nhzbs8bmrixcdpjhwijgh4gs-libabw-0.1.2/bin/abw2raw
shrinking /nix/store/lrz26j93nhzbs8bmrixcdpjhwijgh4gs-libabw-0.1.2/lib/libabw-0.1.so.1.0.2
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lrz26j93nhzbs8bmrixcdpjhwijgh4gs-libabw-0.1.2/lib  /nix/store/lrz26j93nhzbs8bmrixcdpjhwijgh4gs-libabw-0.1.2/bin
patching script interpreter paths in /nix/store/lrz26j93nhzbs8bmrixcdpjhwijgh4gs-libabw-0.1.2
checking for references to /build in /nix/store/lrz26j93nhzbs8bmrixcdpjhwijgh4gs-libabw-0.1.2...
/nix/store/lrz26j93nhzbs8bmrixcdpjhwijgh4gs-libabw-0.1.2
```

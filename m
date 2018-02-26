From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drumkv1: 0.8.5 -> 0.8.6
Date: Mon, 26 Feb 2018 06:46:50 +0000
Message-ID: <35615.c368405812@nixpkgs.nixlore.dev>
In-Reply-To: <35615@nixpkgs.nixlore.dev>
References: <35615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35615#issuecomment-368405812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35615&attempt_id=92d920a8-8b98-4e2f-9de1-3ef14286d5a9)

Partial log (click to expand)
```
shrinking /nix/store/3bdjlsdrpimzycds80iknswqcknwa3lr-drumkv1-0.8.6/lib/lv2/drumkv1.lv2/drumkv1.so
shrinking /nix/store/3bdjlsdrpimzycds80iknswqcknwa3lr-drumkv1-0.8.6/lib/libdrumkv1_ui.so.0.8.6
shrinking /nix/store/3bdjlsdrpimzycds80iknswqcknwa3lr-drumkv1-0.8.6/lib/libdrumkv1.so.0.8.6
gzipping man pages under /nix/store/3bdjlsdrpimzycds80iknswqcknwa3lr-drumkv1-0.8.6/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3bdjlsdrpimzycds80iknswqcknwa3lr-drumkv1-0.8.6/lib  /nix/store/3bdjlsdrpimzycds80iknswqcknwa3lr-drumkv1-0.8.6/bin
patching script interpreter paths in /nix/store/3bdjlsdrpimzycds80iknswqcknwa3lr-drumkv1-0.8.6
checking for references to /build in /nix/store/3bdjlsdrpimzycds80iknswqcknwa3lr-drumkv1-0.8.6...
postPatchMkspecs
/nix/store/3bdjlsdrpimzycds80iknswqcknwa3lr-drumkv1-0.8.6
```

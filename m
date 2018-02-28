From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samplv1: 0.8.5 -> 0.8.6
Date: Wed, 28 Feb 2018 18:07:35 +0000
Message-ID: <36009.c369329146@nixpkgs.nixlore.dev>
In-Reply-To: <36009@nixpkgs.nixlore.dev>
References: <36009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36009#issuecomment-369329146
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36009&attempt_id=70d90a0e-6e6a-43d0-bfed-1ab9e1cd3d4b)

Partial log (click to expand)
```
shrinking /nix/store/7wvb2y1hyvk19xkfy0na6mx08fxhk6j3-samplv1-0.8.6/lib/lv2/samplv1.lv2/samplv1.so
shrinking /nix/store/7wvb2y1hyvk19xkfy0na6mx08fxhk6j3-samplv1-0.8.6/lib/libsamplv1_ui.so.0.8.6
shrinking /nix/store/7wvb2y1hyvk19xkfy0na6mx08fxhk6j3-samplv1-0.8.6/lib/libsamplv1.so.0.8.6
gzipping man pages under /nix/store/7wvb2y1hyvk19xkfy0na6mx08fxhk6j3-samplv1-0.8.6/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7wvb2y1hyvk19xkfy0na6mx08fxhk6j3-samplv1-0.8.6/lib  /nix/store/7wvb2y1hyvk19xkfy0na6mx08fxhk6j3-samplv1-0.8.6/bin
patching script interpreter paths in /nix/store/7wvb2y1hyvk19xkfy0na6mx08fxhk6j3-samplv1-0.8.6
checking for references to /build in /nix/store/7wvb2y1hyvk19xkfy0na6mx08fxhk6j3-samplv1-0.8.6...
postPatchMkspecs
/nix/store/7wvb2y1hyvk19xkfy0na6mx08fxhk6j3-samplv1-0.8.6
```

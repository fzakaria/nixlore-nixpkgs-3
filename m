From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kronometer: 2.1.3 -> 2.2.1
Date: Tue, 27 Feb 2018 05:18:00 +0000
Message-ID: <35747.c368750610@nixpkgs.nixlore.dev>
In-Reply-To: <35747@nixpkgs.nixlore.dev>
References: <35747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35747#issuecomment-368750610
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35747&attempt_id=ae0a1647-8370-4aaa-9fdc-63613dcac743)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/w6khjjpz04rbivyrik3izvmlyhfqslgn-kronometer-2.2.1
shrinking /nix/store/w6khjjpz04rbivyrik3izvmlyhfqslgn-kronometer-2.2.1/bin/.kronometer-wrapped
gzipping man pages under /nix/store/w6khjjpz04rbivyrik3izvmlyhfqslgn-kronometer-2.2.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/w6khjjpz04rbivyrik3izvmlyhfqslgn-kronometer-2.2.1/bin
patching script interpreter paths in /nix/store/w6khjjpz04rbivyrik3izvmlyhfqslgn-kronometer-2.2.1
checking for references to /build in /nix/store/w6khjjpz04rbivyrik3izvmlyhfqslgn-kronometer-2.2.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/w6khjjpz04rbivyrik3izvmlyhfqslgn-kronometer-2.2.1
```

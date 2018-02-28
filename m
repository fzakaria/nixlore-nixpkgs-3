From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shapelib: 1.4.0 -> 1.4.1
Date: Wed, 28 Feb 2018 17:39:41 +0000
Message-ID: <36019.c369319784@nixpkgs.nixlore.dev>
In-Reply-To: <36019@nixpkgs.nixlore.dev>
References: <36019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36019#issuecomment-369319784
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36019&attempt_id=8e250f47-764e-48de-b3a3-6a65d6a74a59)

Partial log (click to expand)
```
shrinking /nix/store/w6gi1d802bqngg7abzml9g88z1vp3nfn-shapelib-1.4.1/bin/shpadd
shrinking /nix/store/w6gi1d802bqngg7abzml9g88z1vp3nfn-shapelib-1.4.1/bin/dbfdump
shrinking /nix/store/w6gi1d802bqngg7abzml9g88z1vp3nfn-shapelib-1.4.1/bin/dbfcreate
shrinking /nix/store/w6gi1d802bqngg7abzml9g88z1vp3nfn-shapelib-1.4.1/bin/dbfadd
shrinking /nix/store/w6gi1d802bqngg7abzml9g88z1vp3nfn-shapelib-1.4.1/lib/libshp.so.2.0.2
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/w6gi1d802bqngg7abzml9g88z1vp3nfn-shapelib-1.4.1/lib  /nix/store/w6gi1d802bqngg7abzml9g88z1vp3nfn-shapelib-1.4.1/bin
patching script interpreter paths in /nix/store/w6gi1d802bqngg7abzml9g88z1vp3nfn-shapelib-1.4.1
checking for references to /build in /nix/store/w6gi1d802bqngg7abzml9g88z1vp3nfn-shapelib-1.4.1...
/nix/store/w6gi1d802bqngg7abzml9g88z1vp3nfn-shapelib-1.4.1
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appstream: 0.10.6 -> 0.11.8 (and add appstream-qt)
Date: Thu, 22 Feb 2018 07:45:58 +0000
Message-ID: <35308.c367594205@nixpkgs.nixlore.dev>
In-Reply-To: <35308@nixpkgs.nixlore.dev>
References: <35308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35308#issuecomment-367594205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35308&attempt_id=2a0212f2-fa7a-4f14-ab12-ff98e0414cdc)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1msy05g0zyn4khmjzkfnpjk6ks29yf1s-appstream-qt-0.11.8
shrinking /nix/store/1msy05g0zyn4khmjzkfnpjk6ks29yf1s-appstream-qt-0.11.8/lib/libAppStreamQt.so.0.11.8
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1msy05g0zyn4khmjzkfnpjk6ks29yf1s-appstream-qt-0.11.8/lib
patching script interpreter paths in /nix/store/1msy05g0zyn4khmjzkfnpjk6ks29yf1s-appstream-qt-0.11.8
checking for references to /build in /nix/store/1msy05g0zyn4khmjzkfnpjk6ks29yf1s-appstream-qt-0.11.8...
postPatchMkspecs
postPatchMkspecs
/nix/store/97kb89am3fvv4vh2v4jx0xmv3cay0gg2-appstream-0.11.8
/nix/store/1msy05g0zyn4khmjzkfnpjk6ks29yf1s-appstream-qt-0.11.8
```

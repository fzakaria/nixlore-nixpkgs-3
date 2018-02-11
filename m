From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnemosyne: 2.3.2 -> 2.6
Date: Sun, 11 Feb 2018 10:36:25 +0000
Message-ID: <32799.c364741213@nixpkgs.nixlore.dev>
In-Reply-To: <32799@nixpkgs.nixlore.dev>
References: <32799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32799#issuecomment-364741213
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.32799&attempt_id=adb42a6a-643a-4996-9357-30a5108dfedd)

Partial log (click to expand)
```
Installing collected packages: Mnemosyne
Successfully installed Mnemosyne-2.6
/build/Mnemosyne-2.6
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0yv0r927y86p86n76l4pkrdyd24ds5k6-mnemosyne-2.6
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0yv0r927y86p86n76l4pkrdyd24ds5k6-mnemosyne-2.6/lib  /nix/store/0yv0r927y86p86n76l4pkrdyd24ds5k6-mnemosyne-2.6/bin
patching script interpreter paths in /nix/store/0yv0r927y86p86n76l4pkrdyd24ds5k6-mnemosyne-2.6
checking for references to /build in /nix/store/0yv0r927y86p86n76l4pkrdyd24ds5k6-mnemosyne-2.6...
wrapping `/nix/store/0yv0r927y86p86n76l4pkrdyd24ds5k6-mnemosyne-2.6/bin/mnemosyne'...
```

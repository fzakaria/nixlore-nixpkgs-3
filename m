From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unclutter-xfixes: 1.2 -> 1.3
Date: Wed, 28 Feb 2018 18:05:26 +0000
Message-ID: <36075.c369328433@nixpkgs.nixlore.dev>
In-Reply-To: <36075@nixpkgs.nixlore.dev>
References: <36075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36075#issuecomment-369328433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36075&attempt_id=6c0ee692-0571-4c75-8cc7-d4aafa0e5755)

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/8a6zc1my49yqlr28ldlp6n4k7iwlr1f0-unclutter-xfixes-1.3/man to /nix/store/8a6zc1my49yqlr28ldlp6n4k7iwlr1f0-unclutter-xfixes-1.3/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/8a6zc1my49yqlr28ldlp6n4k7iwlr1f0-unclutter-xfixes-1.3
shrinking /nix/store/8a6zc1my49yqlr28ldlp6n4k7iwlr1f0-unclutter-xfixes-1.3/bin/unclutter
gzipping man pages under /nix/store/8a6zc1my49yqlr28ldlp6n4k7iwlr1f0-unclutter-xfixes-1.3/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8a6zc1my49yqlr28ldlp6n4k7iwlr1f0-unclutter-xfixes-1.3/bin
patching script interpreter paths in /nix/store/8a6zc1my49yqlr28ldlp6n4k7iwlr1f0-unclutter-xfixes-1.3
checking for references to /build in /nix/store/8a6zc1my49yqlr28ldlp6n4k7iwlr1f0-unclutter-xfixes-1.3...
/nix/store/8a6zc1my49yqlr28ldlp6n4k7iwlr1f0-unclutter-xfixes-1.3
```

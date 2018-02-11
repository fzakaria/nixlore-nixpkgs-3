From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnemosyne: 2.3.2 -> 2.6
Date: Sun, 11 Feb 2018 11:00:11 +0000
Message-ID: <32799.c364742596@nixpkgs.nixlore.dev>
In-Reply-To: <32799@nixpkgs.nixlore.dev>
References: <32799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32799#issuecomment-364742596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.32799&attempt_id=57864206-8a92-400a-97df-50e367e4575b)

Partial log (click to expand)
```
Successfully installed Mnemosyne-2.6
/build/Mnemosyne-2.6
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lf3an830516188bz76ag634bbfj3ragq-mnemosyne-2.6
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lf3an830516188bz76ag634bbfj3ragq-mnemosyne-2.6/lib  /nix/store/lf3an830516188bz76ag634bbfj3ragq-mnemosyne-2.6/bin
patching script interpreter paths in /nix/store/lf3an830516188bz76ag634bbfj3ragq-mnemosyne-2.6
checking for references to /build in /nix/store/lf3an830516188bz76ag634bbfj3ragq-mnemosyne-2.6...
wrapping `/nix/store/lf3an830516188bz76ag634bbfj3ragq-mnemosyne-2.6/bin/mnemosyne'...
/nix/store/lf3an830516188bz76ag634bbfj3ragq-mnemosyne-2.6
```

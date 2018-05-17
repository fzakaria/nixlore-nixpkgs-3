From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neofetch: 3.4.0 -> 4.0.0
Date: Thu, 17 May 2018 23:22:36 +0000
Message-ID: <40651.c390043800@nixpkgs.nixlore.dev>
In-Reply-To: <40651@nixpkgs.nixlore.dev>
References: <40651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40651#issuecomment-390043800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40651&attempt_id=e97ed432-0213-48d5-b357-fdcef96484ca)

Attempted: neofetch

Partial log (click to expand)
```
no configure script, doing nothing
installing
install flags: install PREFIX=\$\(out\) SYSCONFDIR=\$\(out\)/etc
post-installation fixup
gzipping man pages under /nix/store/ss23v2pi8w28xhb5jrwgbzs848isizd9-neofetch-4.0.0/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ss23v2pi8w28xhb5jrwgbzs848isizd9-neofetch-4.0.0/bin
patching script interpreter paths in /nix/store/ss23v2pi8w28xhb5jrwgbzs848isizd9-neofetch-4.0.0
/nix/store/ss23v2pi8w28xhb5jrwgbzs848isizd9-neofetch-4.0.0/bin/neofetch: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/ss23v2pi8w28xhb5jrwgbzs848isizd9-neofetch-4.0.0
```

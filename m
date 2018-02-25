From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autojump: 22.5.0 -> 22.5.1
Date: Sun, 25 Feb 2018 10:23:23 +0000
Message-ID: <35524.c368298319@nixpkgs.nixlore.dev>
In-Reply-To: <35524@nixpkgs.nixlore.dev>
References: <35524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35524#issuecomment-368298319
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35524&attempt_id=d4beba2f-5bd8-4c5b-aeb4-b6fd3654265f)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bk3rs6sgaaq8g458nzk77w7pnzn4hn54-autojump-22.5.1
gzipping man pages under /nix/store/bk3rs6sgaaq8g458nzk77w7pnzn4hn54-autojump-22.5.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bk3rs6sgaaq8g458nzk77w7pnzn4hn54-autojump-22.5.1/bin
patching script interpreter paths in /nix/store/bk3rs6sgaaq8g458nzk77w7pnzn4hn54-autojump-22.5.1
/nix/store/bk3rs6sgaaq8g458nzk77w7pnzn4hn54-autojump-22.5.1/bin/autojump-share: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/bk3rs6sgaaq8g458nzk77w7pnzn4hn54-autojump-22.5.1/bin/autojump: interpreter directive changed from "/usr/bin/env python" to "/nix/store/5crgsfgy8n7v50hrihx4mhxdqa01nrmw-python-2.7.14/bin/python"
checking for references to /build in /nix/store/bk3rs6sgaaq8g458nzk77w7pnzn4hn54-autojump-22.5.1...
/nix/store/bk3rs6sgaaq8g458nzk77w7pnzn4hn54-autojump-22.5.1
```

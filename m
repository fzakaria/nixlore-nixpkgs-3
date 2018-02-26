From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eccodes: 2.5.0 -> 2.6.0
Date: Mon, 26 Feb 2018 05:52:03 +0000
Message-ID: <35625.c368397381@nixpkgs.nixlore.dev>
In-Reply-To: <35625@nixpkgs.nixlore.dev>
References: <35625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35625#issuecomment-368397381
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35625&attempt_id=dad5e7ed-1646-4e45-a008-89bd181105fd)

Partial log (click to expand)
```
shrinking /nix/store/y845d2ghkvy4b1bh5fyhd1rp5sk0bavn-eccodes-2.6.0/bin/codes_count
shrinking /nix/store/y845d2ghkvy4b1bh5fyhd1rp5sk0bavn-eccodes-2.6.0/bin/codes_info
shrinking /nix/store/y845d2ghkvy4b1bh5fyhd1rp5sk0bavn-eccodes-2.6.0/lib/libeccodes_f90.so
shrinking /nix/store/y845d2ghkvy4b1bh5fyhd1rp5sk0bavn-eccodes-2.6.0/lib/libeccodes.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/y845d2ghkvy4b1bh5fyhd1rp5sk0bavn-eccodes-2.6.0/lib  /nix/store/y845d2ghkvy4b1bh5fyhd1rp5sk0bavn-eccodes-2.6.0/bin
patching script interpreter paths in /nix/store/y845d2ghkvy4b1bh5fyhd1rp5sk0bavn-eccodes-2.6.0
/nix/store/y845d2ghkvy4b1bh5fyhd1rp5sk0bavn-eccodes-2.6.0/bin/bufr_filter: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/y845d2ghkvy4b1bh5fyhd1rp5sk0bavn-eccodes-2.6.0...
/nix/store/y845d2ghkvy4b1bh5fyhd1rp5sk0bavn-eccodes-2.6.0
```

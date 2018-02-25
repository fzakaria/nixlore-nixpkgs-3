From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfdg: 3.0.2 -> 3.0.9
Date: Sun, 25 Feb 2018 23:01:57 +0000
Message-ID: <35585.c368353536@nixpkgs.nixlore.dev>
In-Reply-To: <35585@nixpkgs.nixlore.dev>
References: <35585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35585#issuecomment-368353536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35585&attempt_id=63e47cb1-5a6e-4eed-a3a9-2e1ad371b088)

Partial log (click to expand)
```
strip cfdg
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g7x1q4i37w88cabc4rdvzlw73q3vx4s0-cfdg-3.0.9
shrinking /nix/store/g7x1q4i37w88cabc4rdvzlw73q3vx4s0-cfdg-3.0.9/bin/cfdg
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g7x1q4i37w88cabc4rdvzlw73q3vx4s0-cfdg-3.0.9/bin
patching script interpreter paths in /nix/store/g7x1q4i37w88cabc4rdvzlw73q3vx4s0-cfdg-3.0.9
checking for references to /build in /nix/store/g7x1q4i37w88cabc4rdvzlw73q3vx4s0-cfdg-3.0.9...
/nix/store/g7x1q4i37w88cabc4rdvzlw73q3vx4s0-cfdg-3.0.9
```

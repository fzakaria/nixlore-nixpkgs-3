From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googler: 3.3 -> 3.5
Date: Wed, 14 Mar 2018 17:34:17 +0000
Message-ID: <36996.c373109467@nixpkgs.nixlore.dev>
In-Reply-To: <36996@nixpkgs.nixlore.dev>
References: <36996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36996#issuecomment-373109467
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36996&attempt_id=4c72514a-ff8c-441d-bd5e-2caba8b740ab)

Attempted: googler

Partial log (click to expand)
```
rm -f googler.1.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f7yfv3al4qr0gsbm65g2j2pnpdldcxfj-googler-3.5
gzipping man pages under /nix/store/f7yfv3al4qr0gsbm65g2j2pnpdldcxfj-googler-3.5/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f7yfv3al4qr0gsbm65g2j2pnpdldcxfj-googler-3.5/bin
patching script interpreter paths in /nix/store/f7yfv3al4qr0gsbm65g2j2pnpdldcxfj-googler-3.5
/nix/store/f7yfv3al4qr0gsbm65g2j2pnpdldcxfj-googler-3.5/bin/googler: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python3"
checking for references to /build in /nix/store/f7yfv3al4qr0gsbm65g2j2pnpdldcxfj-googler-3.5...
/nix/store/f7yfv3al4qr0gsbm65g2j2pnpdldcxfj-googler-3.5
```

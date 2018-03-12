From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lumail: 2.9 -> 3.1
Date: Mon, 12 Mar 2018 15:35:46 +0000
Message-ID: <32710.c372353250@nixpkgs.nixlore.dev>
In-Reply-To: <32710@nixpkgs.nixlore.dev>
References: <32710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32710#issuecomment-372353250
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.32710&attempt_id=8d16feee-efd9-44c4-85a0-22683aea3e0b)

Attempted: lumail

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/67y8nq17mfch0bn2ni19yc8vmhj5lwjz-lumail-3.1
shrinking /nix/store/67y8nq17mfch0bn2ni19yc8vmhj5lwjz-lumail-3.1/bin/.lumail2-wrapped
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/67y8nq17mfch0bn2ni19yc8vmhj5lwjz-lumail-3.1/bin
patching script interpreter paths in /nix/store/67y8nq17mfch0bn2ni19yc8vmhj5lwjz-lumail-3.1
checking for references to /build in /nix/store/67y8nq17mfch0bn2ni19yc8vmhj5lwjz-lumail-3.1...
/nix/store/67y8nq17mfch0bn2ni19yc8vmhj5lwjz-lumail-3.1
```

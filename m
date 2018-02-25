From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browserpass: 2.0.10 -> 2.0.11
Date: Sun, 25 Feb 2018 21:28:37 +0000
Message-ID: <35574.c368346337@nixpkgs.nixlore.dev>
In-Reply-To: <35574@nixpkgs.nixlore.dev>
References: <35574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35574#issuecomment-368346337
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35574&attempt_id=ae2555ad-f4aa-4845-80ba-8331fc12c8c1)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5r86776a65l6wsffgf3bb9pnma8z9rvz-browserpass-2.0.11-bin/lib  /nix/store/5r86776a65l6wsffgf3bb9pnma8z9rvz-browserpass-2.0.11-bin/bin
patching script interpreter paths in /nix/store/5r86776a65l6wsffgf3bb9pnma8z9rvz-browserpass-2.0.11-bin
checking for references to /build in /nix/store/5r86776a65l6wsffgf3bb9pnma8z9rvz-browserpass-2.0.11-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/f6avvzc12axaqgm74prys09cg5vgqmgg-browserpass-2.0.11
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/f6avvzc12axaqgm74prys09cg5vgqmgg-browserpass-2.0.11
/nix/store/f6avvzc12axaqgm74prys09cg5vgqmgg-browserpass-2.0.11/share/go/src/github.com/dannyvankooten/browserpass/install.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/f6avvzc12axaqgm74prys09cg5vgqmgg-browserpass-2.0.11...
/nix/store/5r86776a65l6wsffgf3bb9pnma8z9rvz-browserpass-2.0.11-bin
```

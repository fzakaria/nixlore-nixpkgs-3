From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: fix build with qt 5.11
Date: Sun, 24 Jun 2018 17:48:35 +0000
Message-ID: <42381.c399774306@nixpkgs.nixlore.dev>
In-Reply-To: <42381@nixpkgs.nixlore.dev>
References: <42381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42381#issuecomment-399774306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42381&attempt_id=83c9b5ad-ad67-46d8-8cee-2c602d229270)

Attempted: keepassxc

Partial log (click to expand)
```
shrinking /nix/store/9q3ffr5lyakf23hbvrrh4hm6sy5wsksh-keepassxc-2.3.3/bin/keepassxc-proxy
shrinking /nix/store/9q3ffr5lyakf23hbvrrh4hm6sy5wsksh-keepassxc-2.3.3/bin/keepassxc-cli
shrinking /nix/store/9q3ffr5lyakf23hbvrrh4hm6sy5wsksh-keepassxc-2.3.3/lib/keepassxc/libkeepassx-autotype-xcb.so
gzipping man pages under /nix/store/9q3ffr5lyakf23hbvrrh4hm6sy5wsksh-keepassxc-2.3.3/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9q3ffr5lyakf23hbvrrh4hm6sy5wsksh-keepassxc-2.3.3/lib  /nix/store/9q3ffr5lyakf23hbvrrh4hm6sy5wsksh-keepassxc-2.3.3/bin
patching script interpreter paths in /nix/store/9q3ffr5lyakf23hbvrrh4hm6sy5wsksh-keepassxc-2.3.3
checking for references to /build in /nix/store/9q3ffr5lyakf23hbvrrh4hm6sy5wsksh-keepassxc-2.3.3...
postPatchMkspecs
postPatchMkspecs
```

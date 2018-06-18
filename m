From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copyq: 3.3.1 -> 3.5.0
Date: Mon, 18 Jun 2018 07:50:57 +0000
Message-ID: <42100.c397970267@nixpkgs.nixlore.dev>
In-Reply-To: <42100@nixpkgs.nixlore.dev>
References: <42100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42100#issuecomment-397970267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42100&attempt_id=2bbce3f9-430e-4f86-9288-94df3625db80)

Attempted: copyq

Partial log (click to expand)
```
shrinking /nix/store/l9xnpyi32cs1n9ydrzmy25mkzlgkc9dp-CopyQ-3.5.0/lib/copyq/plugins/libitemtext.so
shrinking /nix/store/l9xnpyi32cs1n9ydrzmy25mkzlgkc9dp-CopyQ-3.5.0/lib/copyq/plugins/libitemsync.so
shrinking /nix/store/l9xnpyi32cs1n9ydrzmy25mkzlgkc9dp-CopyQ-3.5.0/lib/copyq/plugins/libitemweb.so
gzipping man pages under /nix/store/l9xnpyi32cs1n9ydrzmy25mkzlgkc9dp-CopyQ-3.5.0/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l9xnpyi32cs1n9ydrzmy25mkzlgkc9dp-CopyQ-3.5.0/lib  /nix/store/l9xnpyi32cs1n9ydrzmy25mkzlgkc9dp-CopyQ-3.5.0/bin
patching script interpreter paths in /nix/store/l9xnpyi32cs1n9ydrzmy25mkzlgkc9dp-CopyQ-3.5.0
checking for references to /build in /nix/store/l9xnpyi32cs1n9ydrzmy25mkzlgkc9dp-CopyQ-3.5.0...
postPatchMkspecs
/nix/store/l9xnpyi32cs1n9ydrzmy25mkzlgkc9dp-CopyQ-3.5.0
```

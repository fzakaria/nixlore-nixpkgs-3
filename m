From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ginac: 1.7.2 -> 1.7.4
Date: Thu, 08 Mar 2018 17:02:53 +0000
Message-ID: <36537.c371552446@nixpkgs.nixlore.dev>
In-Reply-To: <36537@nixpkgs.nixlore.dev>
References: <36537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36537#issuecomment-371552446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36537&attempt_id=2d7e41d1-0e7c-4cbe-b70f-c62d5cb594a6)

Partial log (click to expand)
```
shrinking /nix/store/0pza0csxnvdpxw7j6pk16c35njd9py71-ginac-1.7.4/bin/viewgar
shrinking /nix/store/0pza0csxnvdpxw7j6pk16c35njd9py71-ginac-1.7.4/bin/ginsh
shrinking /nix/store/0pza0csxnvdpxw7j6pk16c35njd9py71-ginac-1.7.4/lib/libginac.so.6.2.0
gzipping man pages under /nix/store/0pza0csxnvdpxw7j6pk16c35njd9py71-ginac-1.7.4/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0pza0csxnvdpxw7j6pk16c35njd9py71-ginac-1.7.4/lib  /nix/store/0pza0csxnvdpxw7j6pk16c35njd9py71-ginac-1.7.4/libexec  /nix/store/0pza0csxnvdpxw7j6pk16c35njd9py71-ginac-1.7.4/bin
patching script interpreter paths in /nix/store/0pza0csxnvdpxw7j6pk16c35njd9py71-ginac-1.7.4
/nix/store/0pza0csxnvdpxw7j6pk16c35njd9py71-ginac-1.7.4/libexec/ginac-excompiler: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/0pza0csxnvdpxw7j6pk16c35njd9py71-ginac-1.7.4...
/nix/store/0pza0csxnvdpxw7j6pk16c35njd9py71-ginac-1.7.4
```

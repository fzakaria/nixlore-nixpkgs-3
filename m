From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drumkv1: 0.9.2 -> 0.9.3
Date: Mon, 19 Nov 2018 23:11:04 +0000
Message-ID: <50800.c440075863@nixpkgs.nixlore.dev>
In-Reply-To: <50800@nixpkgs.nixlore.dev>
References: <50800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50800#issuecomment-440075863
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50800&attempt_id=0729c2d7-0c27-4218-9354-91e8638bc7c2)

Attempted: drumkv1

Partial log (click to expand)
```
shrinking /nix/store/39ha6sj7wcf37binp2fp6v0jf163fyam-drumkv1-0.9.3/lib/lv2/drumkv1.lv2/drumkv1.so
shrinking /nix/store/39ha6sj7wcf37binp2fp6v0jf163fyam-drumkv1-0.9.3/lib/libdrumkv1_ui.so.0.9.3
shrinking /nix/store/39ha6sj7wcf37binp2fp6v0jf163fyam-drumkv1-0.9.3/lib/libdrumkv1.so.0.9.3
gzipping man pages under /nix/store/39ha6sj7wcf37binp2fp6v0jf163fyam-drumkv1-0.9.3/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/39ha6sj7wcf37binp2fp6v0jf163fyam-drumkv1-0.9.3/lib  /nix/store/39ha6sj7wcf37binp2fp6v0jf163fyam-drumkv1-0.9.3/bin
patching script interpreter paths in /nix/store/39ha6sj7wcf37binp2fp6v0jf163fyam-drumkv1-0.9.3
checking for references to /build in /nix/store/39ha6sj7wcf37binp2fp6v0jf163fyam-drumkv1-0.9.3...
postPatchMkspecs
/nix/store/39ha6sj7wcf37binp2fp6v0jf163fyam-drumkv1-0.9.3
```

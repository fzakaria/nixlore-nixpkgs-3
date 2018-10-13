From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblinear: 2.20 -> 2.21
Date: Sat, 13 Oct 2018 09:26:56 +0000
Message-ID: <48304.c429525600@nixpkgs.nixlore.dev>
In-Reply-To: <48304@nixpkgs.nixlore.dev>
References: <48304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48304#issuecomment-429525600
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48304&attempt_id=8fdafd33-e9cc-4bf7-8674-0460a9f32c75)

Attempted: liblinear

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fxnxyxmxfb0li9f3xwj5j92nw2cx9ks3-liblinear-2.21
shrinking /nix/store/fxnxyxmxfb0li9f3xwj5j92nw2cx9ks3-liblinear-2.21/lib/liblinear.3.so
shrinking /nix/store/fxnxyxmxfb0li9f3xwj5j92nw2cx9ks3-liblinear-2.21/bin/liblinear-predict
shrinking /nix/store/fxnxyxmxfb0li9f3xwj5j92nw2cx9ks3-liblinear-2.21/bin/liblinear-train
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fxnxyxmxfb0li9f3xwj5j92nw2cx9ks3-liblinear-2.21/lib  /nix/store/fxnxyxmxfb0li9f3xwj5j92nw2cx9ks3-liblinear-2.21/bin
patching script interpreter paths in /nix/store/fxnxyxmxfb0li9f3xwj5j92nw2cx9ks3-liblinear-2.21
checking for references to /build in /nix/store/fxnxyxmxfb0li9f3xwj5j92nw2cx9ks3-liblinear-2.21...
/nix/store/fxnxyxmxfb0li9f3xwj5j92nw2cx9ks3-liblinear-2.21
```

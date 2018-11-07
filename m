From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-esr-60: 60.2.2 -> 60.3.0 [critical security fixes]
Date: Wed, 07 Nov 2018 12:11:22 +0000
Message-ID: <49690.c436603428@nixpkgs.nixlore.dev>
In-Reply-To: <49690@nixpkgs.nixlore.dev>
References: <49690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49690#issuecomment-436603428
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49690&attempt_id=ba2d5518-d8e2-4b41-bb82-1f98fddfd9e7)

Attempted: firefox-esr-60

Partial log (click to expand)
```
Hunk #1 succeeded at 581 (offset 108 lines).
Hunk #2 succeeded at 596 (offset 108 lines).
applying patch /nix/store/hbznxg0w5nb08wdy9knvzlghd4l1im1h-aarch64-skia.patch
patching file gfx/skia/skia/src/jumper/SkJumper_stages.cpp
Hunk #1 FAILED at 666.
Hunk #2 FAILED at 686.
2 out of 2 hunks FAILED -- saving rejects to file gfx/skia/skia/src/jumper/SkJumper_stages.cpp.rej
builder for '/nix/store/df5y20ggxsgqwvcfxb68zc7zx846gsx3-firefox-esr-unwrapped-60.3.0esr.drv' failed with exit code 1
cannot build derivation '/nix/store/z3fclj5wga5mbkn4b7i728qiyl5n3792-firefox-60.3.0esr.drv': 1 dependencies couldn't be built
error: build of '/nix/store/z3fclj5wga5mbkn4b7i728qiyl5n3792-firefox-60.3.0esr.drv' failed
```

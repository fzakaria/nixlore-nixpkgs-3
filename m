From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox 61
Date: Tue, 26 Jun 2018 23:41:35 +0000
Message-ID: <42631.c400496781@nixpkgs.nixlore.dev>
In-Reply-To: <42631@nixpkgs.nixlore.dev>
References: <42631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42631#issuecomment-400496781
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42631&attempt_id=897d6843-229f-4c7a-b486-478f75b06126)

Attempted: firefoxPackages.firefox

Partial log (click to expand)
```
Hunk #1 succeeded at 37 (offset 1 line).
patching file toolkit/content/jar.mn
Hunk #1 succeeded at 38 (offset -2 lines).
applying patch /nix/store/hbznxg0w5nb08wdy9knvzlghd4l1im1h-aarch64-skia.patch
patching file gfx/skia/skia/src/jumper/SkJumper_stages.cpp
Hunk #1 FAILED at 666.
Hunk #2 FAILED at 686.
2 out of 2 hunks FAILED -- saving rejects to file gfx/skia/skia/src/jumper/SkJumper_stages.cpp.rej
builder for '/nix/store/w19g9cksa4rbkran995hdmpysqxplmqq-firefox-unwrapped-61.0.drv' failed with exit code 1
error: build of '/nix/store/w19g9cksa4rbkran995hdmpysqxplmqq-firefox-unwrapped-61.0.drv' failed
```

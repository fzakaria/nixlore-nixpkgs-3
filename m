From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: update to 69.0.3497.100 (and others), ran update.sh
Date: Fri, 28 Sep 2018 19:49:48 +0000
Message-ID: <47492.c425546793@nixpkgs.nixlore.dev>
In-Reply-To: <47492@nixpkgs.nixlore.dev>
References: <47492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47492#issuecomment-425546793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47492&attempt_id=20bdd73a-6c65-42f0-bdea-aa649a471343)

Attempted: chromium

The following builds were skipped because they don't evaluate on aarch64-linux: google-chrome

Partial log (click to expand)
```
[4262/31061] CXX obj/skia/skia_core_and_effects/SkRasterClip.o
[4263/31061] CXX obj/skia/skia_core_and_effects/SkReadBuffer.o
[4264/31061] CXX obj/skia/skia_core_and_effects/SkRasterPipelineBlitter.o
[4265/31061] CXX obj/skia/skia_core_and_effects/SkRecordedDrawable.o
[4266/31061] CXX obj/skia/skia_core_and_effects/SkRecordOpts.o
[4267/31061] CXX obj/skia/skia_core_and_effects/SkRecordDraw.o
ninja: build stopped: subcommand failed.
builder for '/nix/store/wdpj4kw3s2j4ppllxdflz476lcvx73nk-chromium-69.0.3497.100.drv' failed with exit code 1
cannot build derivation '/nix/store/cmccirb9x966h60zb9vzj4h0pirq9jla-chromium-69.0.3497.100.drv': 1 dependencies couldn't be built
error: build of '/nix/store/cmccirb9x966h60zb9vzj4h0pirq9jla-chromium-69.0.3497.100.drv' failed
```

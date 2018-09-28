From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: update to 69.0.3497.100 (and others), ran update.sh
Date: Fri, 28 Sep 2018 20:03:34 +0000
Message-ID: <47492.c425550391@nixpkgs.nixlore.dev>
In-Reply-To: <47492@nixpkgs.nixlore.dev>
References: <47492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47492#issuecomment-425550391
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47492&attempt_id=71b6e796-03e7-4a0d-bda5-1189428dcaf5)

Attempted: chromium

Partial log (click to expand)
```
[4263/31061] CXX obj/skia/skia_core_and_effects/SkReadBuffer.o
[4264/31061] CXX obj/skia/skia_core_and_effects/SkRecordedDrawable.o
[4265/31061] CXX obj/skia/skia_core_and_effects/SkRasterPipelineBlitter.o
[4266/31061] CXX obj/skia/skia_core_and_effects/SkRecordOpts.o
[4267/31061] CXX obj/skia/skia_core_and_effects/SkRecordDraw.o
[4268/31061] CXX obj/skia/skia_core_and_effects/SkRecorder.o
ninja: build stopped: subcommand failed.
builder for '/nix/store/wdpj4kw3s2j4ppllxdflz476lcvx73nk-chromium-69.0.3497.100.drv' failed with exit code 1
cannot build derivation '/nix/store/cmccirb9x966h60zb9vzj4h0pirq9jla-chromium-69.0.3497.100.drv': 1 dependencies couldn't be built
error: build of '/nix/store/cmccirb9x966h60zb9vzj4h0pirq9jla-chromium-69.0.3497.100.drv' failed
```

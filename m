From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Increase build timout to two days
Date: Mon, 30 Jul 2018 11:20:37 +0000
Message-ID: <44225.c408830515@nixpkgs.nixlore.dev>
In-Reply-To: <44225@nixpkgs.nixlore.dev>
References: <44225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44225#issuecomment-408830515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44225&attempt_id=020cb626-1459-4d1e-aaac-c3333d57c301)

Attempted: chromium

Partial log (click to expand)
```
[3612/30224] CXX obj/skia/skia_core_and_effects/SkRasterPipelineBlitter.o
[3613/30224] CXX obj/skia/skia_core_and_effects/SkRecordOpts.o
[3614/30224] CXX obj/skia/skia_core_and_effects/SkRecordDraw.o
[3615/30224] CXX obj/skia/skia_core_and_effects/SkPictureData.o
[3616/30224] CXX obj/skia/skia_core_and_effects/SkBlurImageFilter.o
[3617/30224] CXX obj/skia/skia_core_and_effects/SkRecorder.o
ninja: build stopped: subcommand failed.
builder for '/nix/store/fln37ngxyy9pid5mn7jc0gmrd0p94dr5-chromium-68.0.3440.75.drv' failed with exit code 1
cannot build derivation '/nix/store/m0qp8rcxr09jvf7b9x49fy5gw9c6nf2c-chromium-68.0.3440.75.drv': 1 dependencies couldn't be built
error: build of '/nix/store/m0qp8rcxr09jvf7b9x49fy5gw9c6nf2c-chromium-68.0.3440.75.drv' failed
```

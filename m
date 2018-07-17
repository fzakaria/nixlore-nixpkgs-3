From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: do jumbo builds
Date: Tue, 17 Jul 2018 12:56:30 +0000
Message-ID: <43658.c405572103@nixpkgs.nixlore.dev>
In-Reply-To: <43658@nixpkgs.nixlore.dev>
References: <43658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43658#issuecomment-405572103
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43658&attempt_id=d3a8e23d-e457-493c-b5b6-67ba63361da8)

Attempted: chromium

Partial log (click to expand)
```
[4172/19320] CXX obj/skia/skia_core_and_effects/SkMatrixImageFilter.o
[4173/19320] CXX obj/skia/skia_core_and_effects/SkMipMap.o
[4174/19320] CXX obj/skia/skia_core_and_effects/SkMaskFilter.o
[4175/19320] CXX obj/skia/skia_core_and_effects/SkDeferredDisplayListRecorder.o
[4176/19320] CXX obj/services/video_capture/public/mojom/constants/constants.mojom.o
[4177/19320] CXX obj/skia/skia_core_and_effects/SkBlurMF.o
ninja: build stopped: subcommand failed.
builder for '/nix/store/m3wkwxdrzhyvf0azff9h45yfki1hv97q-chromium-67.0.3396.99.drv' failed with exit code 1
cannot build derivation '/nix/store/3afxqcy0n90jaiwjkap240hda67j430k-chromium-67.0.3396.99.drv': 1 dependencies couldn't be built
error: build of '/nix/store/3afxqcy0n90jaiwjkap240hda67j430k-chromium-67.0.3396.99.drv' failed
```

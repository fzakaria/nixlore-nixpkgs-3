From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: delete no longer needed patchset
Date: Fri, 27 Apr 2018 23:10:45 +0000
Message-ID: <39628.c385116078@nixpkgs.nixlore.dev>
In-Reply-To: <39628@nixpkgs.nixlore.dev>
References: <39628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39628#issuecomment-385116078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39628&attempt_id=6746ec3b-b6c1-449f-8993-b49c30c10c92)

Attempted: chromium

Partial log (click to expand)
```
[4494/32000] CXX obj/skia/skia_core_and_effects/GrCircleBlurFragmentProcessor.o
[4495/32000] CXX obj/skia/skia_core_and_effects/SkImage_Raster.o
[4496/32000] CXX obj/skia/skia_core_and_effects/SkOpSegment.o
[4497/32000] CXX obj/skia/skia_core_and_effects/SkArithmeticImageFilter.o
[4498/32000] CXX obj/skia/skia_core_and_effects/SkBlurMaskFilter.o
[4499/32000] CXX obj/skia/skia_core_and_effects/SkPathOpsTSect.o
ninja: build stopped: subcommand failed.
builder for '/nix/store/cf62nixdfh6i1hbaqg91ziqrm2xfcgi6-chromium-66.0.3359.117.drv' failed with exit code 1
cannot build derivation '/nix/store/rcsgrj2b21309f75szsmax7d27s7497n-chromium-66.0.3359.117.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/rcsgrj2b21309f75szsmax7d27s7497n-chromium-66.0.3359.117.drv' failed
```

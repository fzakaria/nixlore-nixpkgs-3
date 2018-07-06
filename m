From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] seafile-client: 6.1.8 -> 6.2.1
Date: Fri, 06 Jul 2018 15:30:41 +0000
Message-ID: <43106.c403067981@nixpkgs.nixlore.dev>
In-Reply-To: <43106@nixpkgs.nixlore.dev>
References: <43106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43106#issuecomment-403067981
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43106&attempt_id=66827ede-9080-4df8-a4bd-bb8a3920549b)

Attempted: libsearpc, seafile-client, seafile-shared

Partial log (click to expand)
```
[7228/16620] CXX obj/skia/skia/SkBitmapController.o
[7229/16620] CXX obj/skia/skia/SkBitmapDevice.o
[7230/16620] CXX obj/skia/skia/SkCachedData.o
[7231/16620] CXX obj/skia/skia/SkBlurImageFilter.o
[7232/16620] CXX obj/skia/skia/benchmarking_canvas.o
[7233/16620] CXX obj/skia/skia/SkBlitter_Sprite.o
[7234/16620] CXX obj/skia/skia/SkBitmapProvider.o
building of '/nix/store/iixzzbhh3arr5kjf3x6ndsfbgwv107qf-qtwebengine-5.11.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/6k1dj7iibxpzbf7zffx0jniwf0lz1i15-seafile-client-6.2.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6k1dj7iibxpzbf7zffx0jniwf0lz1i15-seafile-client-6.2.1.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] exiv2: 0.26.x -> 0.27.x
Date: Sat, 17 Nov 2018 14:17:34 +0000
Message-ID: <50496.c439620381@nixpkgs.nixlore.dev>
In-Reply-To: <50496@nixpkgs.nixlore.dev>
References: <50496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50496#issuecomment-439620381
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50496&attempt_id=3e414864-2009-45a2-8083-98bfd457ed9d)

Attempted: python36Packages.py3exiv2, gegl_0_4

Partial log (click to expand)
```
Build machine cpu family: x86_64
Build machine cpu: x86_64
Found pkg-config: /nix/store/sbg7j9ghnhl3kiw5gck9khhr2wwd5y8f-pkg-config-0.29.2/bin/pkg-config (0.29.2)

meson.build:5:0: ERROR:  Native dependency 'exiv2' not found

A full log can be found at /build/gexiv2-0.10.8/build/meson-logs/meson-log.txt
builder for '/nix/store/rilp4wgyvqj4pmaglbqgc03a5ij08hbj-gexiv2-0.10.8.drv' failed with exit code 1
cannot build derivation '/nix/store/jn91g4amayjic46m4bgqg8299i84h4ac-gegl-0.4.12.drv': 1 dependencies couldn't be built
error: build of '/nix/store/47130d260x050xcy7fm67c1d1qsrkrk7-python3.6-py3exiv2-0.4.0.drv', '/nix/store/jn91g4amayjic46m4bgqg8299i84h4ac-gegl-0.4.12.drv' failed
```

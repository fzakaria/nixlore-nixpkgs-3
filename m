From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgsf: 1.14.41 -> 1.14.42
Date: Tue, 27 Feb 2018 10:31:26 +0000
Message-ID: <35772.c368824121@nixpkgs.nixlore.dev>
In-Reply-To: <35772@nixpkgs.nixlore.dev>
References: <35772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35772#issuecomment-368824121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35772&attempt_id=47b15726-7e5d-4956-94e1-03c9805b23fd)

Partial log (click to expand)
```
cannot build derivation '/nix/store/nlfs50c8b7rbaadgjs1q9cm0g2va5b4r-apple-framework-QuartzCore.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/fzffk33j4j715r9b4gs3azfw351pwlgp-cmake-3.10.2.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/k5mfj264gk9p8x4bwmbl71v66x475xlg-apple-framework-Carbon.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/lc5fhp0mn979zfqk7rb8gb2mz1kcgkxi-jasper-2.0.14.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/23cablcwfkf96sz5jvcsb7s5jiidk86l-cairo-1.14.10.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/4gbdglyzd2kwrf07dcgld1hfaxgr9w1c-absolute_gir_path.patch.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/9bx3axs4v2z2m33k1d1g2bdgjzxf0mm5-gobject-introspection-1.54.1.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/f88lfjavfh05vmlw9rbd6734rjfp5d62-gdk-pixbuf-2.36.7.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/kx05ljhg4w28asi03jlfvij08asyg291-libgsf-1.14.42.drv': 13 dependencies couldn't be built
error: build of '/nix/store/kx05ljhg4w28asi03jlfvij08asyg291-libgsf-1.14.42.drv' failed
```

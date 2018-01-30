From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_gegl=5F0=5F3:_0.3.26_=E2=86=92_0.3.28?=
Date: Tue, 30 Jan 2018 18:27:58 +0000
Message-ID: <34428.r92669820@nixpkgs.nixlore.dev>
In-Reply-To: <34428@nixpkgs.nixlore.dev>
References: <34428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34428#pullrequestreview-92669820
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34428)

Partial log (click to expand)
```
 /nix/store/mz2b2z9v7zczmanqi11n2lf6zixhb60x-coreutils-8.29/bin/mkdir -p '/nix/store/vcna1p0im8i41ds4g7zai8qy79zfzcgm-babl-0.1.42/lib/pkgconfig'
 /nix/store/mz2b2z9v7zczmanqi11n2lf6zixhb60x-coreutils-8.29/bin/install -c -m 644 babl.pc '/nix/store/vcna1p0im8i41ds4g7zai8qy79zfzcgm-babl-0.1.42/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-babl-0.1.42.drv-0/babl-0.1.42'
make[1]: Leaving directory '/private/tmp/nix-build-babl-0.1.42.drv-0/babl-0.1.42'
post-installation fixup
strip is /nix/store/i1zz228nl3bljcbb83fq0rq7lr7nvv4y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vcna1p0im8i41ds4g7zai8qy79zfzcgm-babl-0.1.42/lib
patching script interpreter paths in /nix/store/vcna1p0im8i41ds4g7zai8qy79zfzcgm-babl-0.1.42
cannot build derivation '/nix/store/c2w8haq3hr4p357fwi95hd3pgkkhd6pl-gegl-0.3.28.drv': 1 dependencies couldn't be built
error: build of '/nix/store/c2w8haq3hr4p357fwi95hd3pgkkhd6pl-gegl-0.3.28.drv' failed
```

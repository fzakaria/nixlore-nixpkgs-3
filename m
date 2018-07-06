From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: 8.500.1 -> 8.600.0
Date: Fri, 06 Jul 2018 16:23:25 +0000
Message-ID: <43059.c403081791@nixpkgs.nixlore.dev>
In-Reply-To: <43059@nixpkgs.nixlore.dev>
References: <43059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43059#issuecomment-403081791
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43059&attempt_id=25045301-e7bd-4430-a6e0-2d3654a63a9e)

Attempted: gnss-sdr

Partial log (click to expand)
```
-- Installing: /build/source/build/volk_gnsssdr_module/install/lib/python2.7/site-packages/volk_gnsssdr_modtool/volk_gnsssdr_modtool_generate.pyc
-- Installing: /build/source/build/volk_gnsssdr_module/install/lib/python2.7/site-packages/volk_gnsssdr_modtool/__init__.pyo
-- Installing: /build/source/build/volk_gnsssdr_module/install/lib/python2.7/site-packages/volk_gnsssdr_modtool/cfg.pyo
-- Installing: /build/source/build/volk_gnsssdr_module/install/lib/python2.7/site-packages/volk_gnsssdr_modtool/volk_gnsssdr_modtool_generate.pyo
-- Installing: /build/source/build/volk_gnsssdr_module/install/bin/volk_gnsssdr_modtool
[ 12%] Completed 'volk_gnsssdr_module'
[ 12%] Built target volk_gnsssdr_module
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/sha99p4drwyybg7m7zv9hyb3l8ca7v2i-gnss-sdr-0.0.9.drv' failed with exit code 2
error: build of '/nix/store/sha99p4drwyybg7m7zv9hyb3l8ca7v2i-gnss-sdr-0.0.9.drv' failed
```

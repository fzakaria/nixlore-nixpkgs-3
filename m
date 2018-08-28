From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: 8.600.0 -> 9.100.5
Date: Tue, 28 Aug 2018 21:17:16 +0000
Message-ID: <45266.c416743690@nixpkgs.nixlore.dev>
In-Reply-To: <45266@nixpkgs.nixlore.dev>
References: <45266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45266#issuecomment-416743690
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45266&attempt_id=e6297620-79e6-48cc-963c-5bf538eda666)

Attempted: gnss-sdr

Partial log (click to expand)
```
-- Installing: /build/source/build/volk_gnsssdr_module/install/lib/python2.7/site-packages/volk_gnsssdr_modtool/volk_gnsssdr_modtool_generate.pyc
-- Installing: /build/source/build/volk_gnsssdr_module/install/lib/python2.7/site-packages/volk_gnsssdr_modtool/__init__.pyo
-- Installing: /build/source/build/volk_gnsssdr_module/install/lib/python2.7/site-packages/volk_gnsssdr_modtool/cfg.pyo
-- Installing: /build/source/build/volk_gnsssdr_module/install/lib/python2.7/site-packages/volk_gnsssdr_modtool/volk_gnsssdr_modtool_generate.pyo
-- Installing: /build/source/build/volk_gnsssdr_module/install/bin/volk_gnsssdr_modtool
[ 14%] Completed 'volk_gnsssdr_module'
[ 14%] Built target volk_gnsssdr_module
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/wpvycjys865zai367cd9v4bvgg845cy7-gnss-sdr-0.0.9.drv' failed with exit code 2
error: build of '/nix/store/wpvycjys865zai367cd9v4bvgg845cy7-gnss-sdr-0.0.9.drv' failed
```

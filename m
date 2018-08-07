From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Palemoon: 27.9.2 -> 27.9.4
Date: Tue, 07 Aug 2018 22:08:43 +0000
Message-ID: <44502.c411219060@nixpkgs.nixlore.dev>
In-Reply-To: <44502@nixpkgs.nixlore.dev>
References: <44502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44502#issuecomment-411219060
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44502&attempt_id=4253733b-ca91-439e-89c6-df3a793d0b72)

Attempted: palemoon

Partial log (click to expand)
```
53:08.12 /build/palemoon-src/layout/style/StyleAnimationValue.cpp:3704:25: warning: 'color' may be used uninitialized in this function [-Wmaybe-uninitialized]
53:08.12    mValue.mColor = aColor;
53:08.13                          ^
53:08.13 /build/palemoon-src/layout/style/StyleAnimationValue.cpp:2998:19: note: 'color' was declared here
53:08.13            nscolor color;
53:08.13                    ^
53:08.44    (deps)       /build/palemoon-src/intl/icu/source/common/unormcmp.cpp
53:09.86    (deps)       /build/palemoon-src/intl/icu/source/common/unorm.cpp
building of '/nix/store/kmv7bjwy2afi2lfg57grkbr2ksrhvz2z-palemoon-27.9.4.drv' timed out after 3600 seconds
error: build of '/nix/store/kmv7bjwy2afi2lfg57grkbr2ksrhvz2z-palemoon-27.9.4.drv' failed
```

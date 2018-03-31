From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 27.8.0 -> 27.8.3
Date: Sat, 31 Mar 2018 08:39:27 +0000
Message-ID: <38189.c377677150@nixpkgs.nixlore.dev>
In-Reply-To: <38189@nixpkgs.nixlore.dev>
References: <38189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38189#issuecomment-377677150
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38189&attempt_id=bbe62ac9-8724-4e40-b141-7d33111afdca)

Attempted: palemoon

Partial log (click to expand)
```
57:15.74    g++  ...  /build/palemoon-src/intl/icu/source/common/simpleformatter.cpp
57:18.93    g++  ...  /build/palemoon-src/intl/icu/source/common/unifiedcache.cpp
57:21.77    g++  ...  /build/palemoon-src/intl/icu/source/common/uloc_keytype.cpp
57:29.38    gcc  ...  /build/palemoon-src/intl/icu/source/common/ubiditransform.c
57:31.42    g++  ...  /build/palemoon-src/intl/icu/source/common/pluralmap.cpp
57:38.11 /nix/store/2b00viz833xdfkaszbhgr63jma2zbsaa-gnumake-4.2.1/bin/make[6]: Making `all' in `i18n'
57:38.15    (deps)       /build/palemoon-src/intl/icu/source/i18n/dayperiodrules.cpp
57:40.25    (deps)       /build/palemoon-src/intl/icu/source/i18n/visibledigits.cpp
building of '/nix/store/17hnwwprfj56dqalfr48k7j7jjc5zzav-palemoon-27.8.3.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/17hnwwprfj56dqalfr48k7j7jjc5zzav-palemoon-27.8.3.drv' failed
```

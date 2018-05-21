From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares: 3.1.12 -> 3.2.0
Date: Mon, 21 May 2018 05:39:49 +0000
Message-ID: <40870.c390558172@nixpkgs.nixlore.dev>
In-Reply-To: <40870@nixpkgs.nixlore.dev>
References: <40870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40870#issuecomment-390558172
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40870&attempt_id=5eb8ddd0-cc73-47e9-b137-ba54802e8321)

Attempted: calamares

Partial log (click to expand)
```
[4712/17529] CXX obj/third_party/icu/bundled_icui18n/utf8collationiterator.o
[4713/17529] CXX obj/third_party/icu/bundled_icuuc/ucnv_io.o
[4714/17529] CXX obj/third_party/icu/bundled_icui18n/uni2name.o
[4715/17529] CXX obj/third_party/icu/bundled_icuuc/uobject.o
[4716/17529] CXX obj/third_party/icu/bundled_icuuc/ucmndata.o
[4717/17529] CXX obj/third_party/icu/bundled_icuuc/umutex.o
[4718/17529] CXX obj/third_party/icu/bundled_icuuc/uhash.o
building of '/nix/store/xvzgq8knl6s0z9y57jkicbjn9grqx1k7-qtwebengine-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wdp25qd9jyq8fmqp9s5fmsa7wc2mhdjw-calamares-3.2.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/wdp25qd9jyq8fmqp9s5fmsa7wc2mhdjw-calamares-3.2.0.drv' failed
```

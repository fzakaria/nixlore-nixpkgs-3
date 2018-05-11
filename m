From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] falkon: 3.0.0 -> 3.0.1
Date: Fri, 11 May 2018 16:21:04 +0000
Message-ID: <40359.c388412977@nixpkgs.nixlore.dev>
In-Reply-To: <40359@nixpkgs.nixlore.dev>
References: <40359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40359#issuecomment-388412977
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40359&attempt_id=73948ae3-f1be-4b07-a244-4e860345efb7)

Attempted: falkon

Partial log (click to expand)
```
[4813/17529] CXX obj/third_party/icu/bundled_icuuc/stubdata.o
[4814/17529] CXX obj/third_party/icu/bundled_icui18n/repattrn.o
[4815/17529] CXX obj/third_party/icu/bundled_icui18n/cpdtrans.o
[4816/17529] CXX obj/third_party/icu/bundled_icui18n/windtfmt.o
[4817/17529] CXX obj/third_party/icu/bundled_icuuc/uidna.o
[4818/17529] CXX obj/third_party/icu/bundled_icui18n/uspoof_impl.o
[4819/17529] CXX obj/third_party/icu/bundled_icui18n/vzone.o
building of '/nix/store/j8zfhsjxn7vkm8lzps9202wa0skjnygx-qtwebengine-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/w8z2hg6slgwbazcslczp4b05q1gydqx0-falkon-3.0.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/w8z2hg6slgwbazcslczp4b05q1gydqx0-falkon-3.0.1.drv' failed
```

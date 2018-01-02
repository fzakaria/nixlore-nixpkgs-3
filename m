From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rssguard: 3.4.2 -> 3.5.5
Date: Tue, 02 Jan 2018 22:14:02 +0000
Message-ID: <33351.r86258390@nixpkgs.nixlore.dev>
In-Reply-To: <33351@nixpkgs.nixlore.dev>
References: <33351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33351#pullrequestreview-86258390
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
[3803/18621] CXX obj/third_party/icu/bundled_icui18n/currfmt.o
[3804/18621] CXX obj/third_party/icu/bundled_icui18n/affixpatternparser.o
[3805/18621] CXX obj/third_party/hunspell/hunspell/suggestmgr.o
[3806/18621] CXX obj/third_party/icu/bundled_icui18n/anytrans.o
[3807/18621] CXX obj/third_party/icu/bundled_icui18n/alphaindex.o
[3808/18621] CXX obj/third_party/icu/bundled_icui18n/bocsu.o
[3809/18621] CXX obj/third_party/icu/bundled_icui18n/basictz.o
building of ‘/nix/store/w3yxnkr8r3bqgd7gyl6kb91yzri2hdf5-qtwebengine-5.9.3.drv’ timed out after 1800 seconds
cannot build derivation ‘/nix/store/v33qbzam18fzpsg86az6pglficz1gbib-rssguard-3.5.5.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/v33qbzam18fzpsg86az6pglficz1gbib-rssguard-3.5.5.drv’ failed
```

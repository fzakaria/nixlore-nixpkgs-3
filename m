From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] KDE: Add KMyMoney
Date: Sat, 28 Apr 2018 13:06:45 +0000
Message-ID: <39647.c385174627@nixpkgs.nixlore.dev>
In-Reply-To: <39647@nixpkgs.nixlore.dev>
References: <39647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39647#issuecomment-385174627
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39647&attempt_id=e8d8bcf8-4d93-47dc-8452-e0311b5bff6e)

Attempted: kmymoney, mpir

Partial log (click to expand)
```
[4622/17529] CXX obj/third_party/icu/bundled_icui18n/repattrn.o
[4623/17529] CXX obj/third_party/icu/bundled_icui18n/sharedbreakiterator.o
[4624/17529] CXX obj/third_party/icu/bundled_icui18n/collationtailoring.o
[4625/17529] CXX obj/third_party/icu/bundled_icui18n/standardplural.o
[4626/17529] CXX obj/third_party/icu/bundled_icui18n/search.o
building of '/nix/store/iq5c59ld0j6zff4vs7a72dri54h2vidb-qtwebengine-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/yl4r9978d9pb5bgwfqydb8s9k8jj7052-python2.7-PyQt-5.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7c2cyxv43cvl4272dm365vqgn15mvq9k-python2.7-weboob-1.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0fsw05f97d1wj6km6fba68xswbg1ag5z-kmymoney-5.0.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0fsw05f97d1wj6km6fba68xswbg1ag5z-kmymoney-5.0.1.drv' failed
```

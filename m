From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: 2.1.1 -> 2.2.2
Date: Tue, 03 Jul 2018 20:23:52 +0000
Message-ID: <42931.c402281636@nixpkgs.nixlore.dev>
In-Reply-To: <42931@nixpkgs.nixlore.dev>
References: <42931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42931#issuecomment-402281636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42931&attempt_id=496d42af-5f62-421a-a4b9-059ce4de53bc)

Attempted: urh

Partial log (click to expand)
```
[4829/16620] CXX obj/third_party/icu/bundled_icui18n/scriptset.o
[4830/16620] CXX obj/third_party/icu/bundled_icui18n/smpdtfst.o
[4831/16620] CXX obj/third_party/icu/bundled_icuuc/uinit.o
[4832/16620] CXX obj/services/service_manager/service_manager/service_manager.o
[4833/16620] CXX obj/third_party/angle/translator/Initialize.o
[4834/16620] CXX obj/third_party/hunspell/hunspell/replist.o
building of '/nix/store/wvq488xi3ynj2yvl9i7r37bp5nylgqg7-qtwebengine-5.11.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/hjl8p6bkwdc6cvzi0qpcjysygj0csagk-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p8f5ca5qh7yik9fs9ia3w9y3xx440sim-urh-2.2.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/p8f5ca5qh7yik9fs9ia3w9y3xx440sim-urh-2.2.2.drv' failed
```

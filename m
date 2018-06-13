From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC/RDY] flent: add manpage + init http-getter
Date: Wed, 13 Jun 2018 15:51:58 +0000
Message-ID: <41614.c396988661@nixpkgs.nixlore.dev>
In-Reply-To: <41614@nixpkgs.nixlore.dev>
References: <41614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41614#issuecomment-396988661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41614&attempt_id=dc4be0ca-6228-4c40-b8dc-33a43898eeb7)

Attempted: flent, http-getter

Partial log (click to expand)
```
[4565/17529] CXX obj/third_party/icu/bundled_icui18n/precision.o
[4566/17529] CXX obj/third_party/WebKit/Source/platform/wtf/wtf/BitVector.o
[4567/17529] CXX obj/third_party/icu/bundled_icui18n/nfsubs.o
[4568/17529] CXX obj/third_party/icu/bundled_icui18n/quant.o
[4569/17529] CXX obj/third_party/icu/bundled_icui18n/regexst.o
[4570/17529] CXX obj/third_party/icu/bundled_icui18n/region.o
building of '/nix/store/lssdkibmydaff326bfilmdkgzmhbdz7k-qtwebengine-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/cdkfra7xdjkzw6gnvhyj8jbsxsv7m2ib-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ijhxi08w5pq520wi5v0lshlpi32ww625-flent-1.2.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ijhxi08w5pq520wi5v0lshlpi32ww625-flent-1.2.2.drv' failed
```

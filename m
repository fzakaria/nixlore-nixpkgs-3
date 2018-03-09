From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.1.1 -> 1.1.2
Date: Fri, 09 Mar 2018 18:21:59 +0000
Message-ID: <36679.c371901329@nixpkgs.nixlore.dev>
In-Reply-To: <36679@nixpkgs.nixlore.dev>
References: <36679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36679#issuecomment-371901329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36679&attempt_id=4ec409f9-df96-4ae0-aa92-d36c812f329a)

Partial log (click to expand)
```
make[2]: Leaving directory '/private/tmp/nix-build-qtlocation-5.10.1.drv-0/qtlocation-everywhere-src-5.10.1/src/plugins'
make[1]: *** [Makefile:205: sub-plugins-make_first] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-qtlocation-5.10.1.drv-0/qtlocation-everywhere-src-5.10.1/src'
make: *** [Makefile:47: sub-src-make_first] Error 2
builder for '/nix/store/n2yz28mcvfmfyvli2vd3vvr6gdi9wcyj-qtlocation-5.10.1.drv' failed with exit code 2
cannot build derivation '/nix/store/zxs7h1db2pbrdynyqgzyf89s10djnkqd-qtwebengine-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ip3yx4cyxg964kmlrril6fhbyi93r07h-qtwebkit-5.9.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v7ngv44hfwnpn9fm2n21wrcy35vdhc5y-python3.6-PyQt-5.10.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/il2g80hpmsm8lcw8bpa9x6nhnmz3dlyp-qutebrowser-1.1.2.drv': 2 dependencies couldn't be built
error: build of '/nix/store/il2g80hpmsm8lcw8bpa9x6nhnmz3dlyp-qutebrowser-1.1.2.drv' failed
```

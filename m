From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: print failed test logs
Date: Sun, 18 Feb 2018 16:21:12 +0000
Message-ID: <35120.c366527296@nixpkgs.nixlore.dev>
In-Reply-To: <35120@nixpkgs.nixlore.dev>
References: <35120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35120#issuecomment-366527296
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35120&attempt_id=53fed3f8-701d-4920-aa34-87e12f615b1c)

Partial log (click to expand)
```
cannot build derivation '/nix/store/rpdk52027lkixwl4bh9q113rgxq40k2i-python-2.7.14.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/4k7r5bsmi1432zdsagwr8m60x3gklwzh-xnu-osx-10.11.6.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/m9r7yfafid6d38y6c1knc6bp9zaqb2hw-IOKit-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/d0frcwv52h5qyjzxl1mm7251j2xggccd-configd-osx-10.8.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/2c1i1a83iwl5413cyhsp9z2mvqj70jm6-python3-3.6.4.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/5md8xazj16dh62ijksh2gj5zm7vgm1wz-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/agbqr7sc0x0v4rlgfbcfkyk2mbynna38-python3.6-bootstrapped-pip-9.0.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/1zcrqp4m0v80yizd3zqr0z1r0c17bn3j-python3.6-setuptools-38.4.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/kcpa15i747h4r8wvivdw11x7pbmsskdp-meson-0.44.0.drv': 6 dependencies couldn't be built
error: build of '/nix/store/kcpa15i747h4r8wvivdw11x7pbmsskdp-meson-0.44.0.drv' failed
```

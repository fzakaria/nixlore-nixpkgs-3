From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Various cross-compilation fixes
Date: Wed, 28 Nov 2018 01:48:32 +0000
Message-ID: <51154.c442287408@nixpkgs.nixlore.dev>
In-Reply-To: <51154@nixpkgs.nixlore.dev>
References: <51154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51154#issuecomment-442287408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51154&attempt_id=597008e8-9b6e-4c1c-80e7-bbfc54698486)

Attempted: freetype, libpfm, wayland

Partial log (click to expand)
```
cannot build derivation '/nix/store/krqp3zpym4l4dyzi874mfqfnxghgh9rb-openssl-1.0.2q.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/018wc0ckbi6qi8yrx2g67chb67hkx809-expect-5.45.4.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ql5cn68lhj4wqfy61rnifzmarbp2bnb3-freetype-2.9.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/k11nfl656vacnzrd7768114b8rf8kril-readline-6.3p08.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/zf3pw47barhsmd8rpcd8rslzr7cb2gic-dejagnu-1.6.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/yhnbnlijqfa48p4x3c8x60jg2m0l3phw-libffi-3.2.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/8h8iinyvbcmsvgqkw1mwbvm094pafgqh-python-2.7.15.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/9aagphgv9n09hjcxgix7d04wgrpafzka-libxml2-2.9.8.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/fs56h4isaapmdmd60kghfmcm12bgxvx9-wayland-1.16.0.drv': 6 dependencies couldn't be built
error: build of '/nix/store/3ck7z0f50s2qk2x6wdq44c53nxqqzyd5-libpfm-4.10.1.drv', '/nix/store/fs56h4isaapmdmd60kghfmcm12bgxvx9-wayland-1.16.0.drv', '/nix/store/ql5cn68lhj4wqfy61rnifzmarbp2bnb3-freetype-2.9.drv' failed
```

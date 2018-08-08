From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin: fix Libsystem compatibility for macOS 10.14
Date: Wed, 08 Aug 2018 23:18:39 +0000
Message-ID: <43140.c411584315@nixpkgs.nixlore.dev>
In-Reply-To: <43140@nixpkgs.nixlore.dev>
References: <43140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43140#issuecomment-411584315
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43140&attempt_id=523f0aa8-0e29-43e4-a7fb-e7061b3d731f)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/736ipzmq75hvl9kbpk5a8bhdycf07hj6-cctools-port-895.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/6r2855c2xzm9kpwrjglkaj7abfhfx4rd-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/vlq5bg91gmrkx8ixv08lran73221swzz-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/rmpwd2kgjj5kncdrr9vx29s7c97wmn5i-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/0zb5fv29g2xgrw16gd0vq1hbdrinnppm-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/rqm51d6xvzbkz5dnv647dwbsl9yvgsfm-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/03906kad6d6dvr8103rr1m3rvngis1i2-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/7xfwp6zh0q5cjvq4zvh1ax131dzf2sj4-clang-wrapper-5.0.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/9wszbnfybg7s9cg5pw08pv336hby0apy-stdenv-darwin.drv': 36 dependencies couldn't be built
error: build of '/nix/store/9wszbnfybg7s9cg5pw08pv336hby0apy-stdenv-darwin.drv' failed
```

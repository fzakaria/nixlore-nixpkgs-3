From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] findutils: disable a bogus test
Date: Fri, 14 Sep 2018 20:38:02 +0000
Message-ID: <46669.c421477770@nixpkgs.nixlore.dev>
In-Reply-To: <46669@nixpkgs.nixlore.dev>
References: <46669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46669#issuecomment-421477770
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46669&attempt_id=2e10e8db-ff7f-4395-8633-0d1fd63754a1)

Attempted: findutils

Partial log (click to expand)
```
cannot build derivation '/nix/store/nppq35402zrgdqiwh4sbzyir1lkgmwrl-binutils-wrapper-2.30.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/dz9qibb8fdin5vqhm85crv8jdhyvknx7-bash-4.4-p23.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/prwxx61njc9zmagvyzsvhij67ha39mj0-bootstrap-stage3-binutils-wrapper.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/qhk8z0am0mh3z0101k3mi64kpzk52nfy-bootstrap-stage3-clang-wrapper.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/a95409hpgycqv8qmxcmvs44ig7r9cnvs-bootstrap-stage3-stdenv-darwin.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/qf02k13w4p4g0l467dvhm6rqjvf5i03z-gmp-6.1.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/zc9dqlh6dlfndgxhz86zc9c4cdkfpivp-xz-5.2.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rcqzrdb2dn52ghqwwizm60wpg1hh3gxs-coreutils-8.29.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/al7q6g46y9gn197dl2bpm4ppp9k7s08w-findutils-4.6.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/al7q6g46y9gn197dl2bpm4ppp9k7s08w-findutils-4.6.0.drv' failed
```

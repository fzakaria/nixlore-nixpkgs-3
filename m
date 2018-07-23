From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Mon, 23 Jul 2018 05:25:32 +0000
Message-ID: <43833.c406942871@nixpkgs.nixlore.dev>
In-Reply-To: <43833@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#issuecomment-406942871
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43833&attempt_id=b9f19ac4-4b13-4d71-8649-2f49c6999d71)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/5gc2nh8rb58amccsk8xizgmzc6izj1qn-gnutar-1.30.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3md31fcj5bf11l6rwvd0pnm1ph3w537m-lzip-1.20.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/mx92q10csskb3zw6rap8vgrm1yscvm2p-binutils-wrapper-2.30.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/9ll0f71gqfvm1x9r54z890cf44a4q5py-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/xszsz3fxprmdzr7dri9awp0hkydwmx3j-ed-1.14.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/dj1kjqby968bsf0ipak7mysy95qhgk98-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/x8nvzhxvm1gn293lrzkkx4ynjzfg9jm8-gcc-wrapper-7.3.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/bbff509xy08k4ydhmkqnbkvsaninjs19-patch-2.7.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/akbw0bmvx7riy68rjda03b4c49cbv8hf-stdenv-linux.drv': 24 dependencies couldn't be built
error: build of '/nix/store/akbw0bmvx7riy68rjda03b4c49cbv8hf-stdenv-linux.drv' failed
```

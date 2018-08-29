From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Measure phase metrics in stdenv
Date: Wed, 29 Aug 2018 13:22:26 +0000
Message-ID: <45744.c416951060@nixpkgs.nixlore.dev>
In-Reply-To: <45744@nixpkgs.nixlore.dev>
References: <45744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45744#issuecomment-416951060
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45744&attempt_id=dd8205db-180a-47f9-acc5-89c2ea69f143)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/sv0rn6rfsjr601jlpyz13s75d9asrisg-cctools-port-895.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/dl0k8x0wbqrn239s84sr9f9kd99nrj73-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/a81l8ixhpdiv748avfss6bxfmrjll3k7-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/7jixhial98c0wncyjh26lwn06hn1haqm-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/p1h7rpzlpjwrwnr408vr2w8j3af020rb-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/d2azar2ynwp9l8mmcgq3iqnli0yw4hxj-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/5ibnfzqqnk3bfrq4xfrcqay9x9n3i77z-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/d6lmhjmyamcmfq852qnglhs61cgb7m9x-clang-wrapper-5.0.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/5kj3v6whs8vq27hy92pa0dhkk3w7zdhk-stdenv-darwin.drv': 36 dependencies couldn't be built
error: build of '/nix/store/5kj3v6whs8vq27hy92pa0dhkk3w7zdhk-stdenv-darwin.drv' failed
```

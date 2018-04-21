From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: enable parallel building
Date: Sat, 21 Apr 2018 10:50:34 +0000
Message-ID: <39251.c383284787@nixpkgs.nixlore.dev>
In-Reply-To: <39251@nixpkgs.nixlore.dev>
References: <39251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39251#issuecomment-383284787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39251&attempt_id=fdff9d55-0170-4477-997f-ad35b05e8341)

Attempted: openssl

Partial log (click to expand)
```
cannot build derivation '/nix/store/q500dd5l84zrj0hw0jm9y4n6dak2sd3h-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/rdbzgs9cmklpzk18cd49ij88pb1mixyc-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/x2yj5y9nb4bjr87b27vfpd13safcghaj-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/q2zzmkl4zcvl9k8hihks9k0qjw8i9cnw-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/1j384dcqvb1x1vhf11lrfid6jxanf6p6-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/8ii2lppgg70ss83jz3pgdkqfnnz10r0w-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/v8mqjfhxh2vz1m9gd6mc9s5v4w69rlcq-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/q8z9w4559m0gfxsq90rd9w9z6ahm4r7w-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/4hl95zqfifbr6d1kna2msslxnbaby1i1-openssl-1.0.2o.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4hl95zqfifbr6d1kna2msslxnbaby1i1-openssl-1.0.2o.drv' failed
```

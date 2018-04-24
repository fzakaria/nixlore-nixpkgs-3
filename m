From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nfs-utils, tcp_wrappers, libnfsidmap: cleanup, fix w/musl
Date: Tue, 24 Apr 2018 23:09:06 +0000
Message-ID: <39448.c384108277@nixpkgs.nixlore.dev>
In-Reply-To: <39448@nixpkgs.nixlore.dev>
References: <39448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39448#issuecomment-384108277
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39448&attempt_id=b939c59b-431e-4d03-94a1-b3ab369ec524)

Attempted: libnfsidmap

The following builds were skipped because they don't evaluate on x86_64-darwin: nfs-utils

Partial log (click to expand)
```
cannot build derivation '/nix/store/7b0p1a9dqn1dk0i67sy87mvizk9xyrmc-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/q500dd5l84zrj0hw0jm9y4n6dak2sd3h-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/rdbzgs9cmklpzk18cd49ij88pb1mixyc-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/x2yj5y9nb4bjr87b27vfpd13safcghaj-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/q2zzmkl4zcvl9k8hihks9k0qjw8i9cnw-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/1j384dcqvb1x1vhf11lrfid6jxanf6p6-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/8ii2lppgg70ss83jz3pgdkqfnnz10r0w-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/v8mqjfhxh2vz1m9gd6mc9s5v4w69rlcq-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/h688c1vq7d0szs3sag74306s9bmnpkl3-libnfsidmap-0.25.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/h688c1vq7d0szs3sag74306s9bmnpkl3-libnfsidmap-0.25.drv' failed
```

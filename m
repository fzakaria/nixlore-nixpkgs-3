From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunistring: 0.9.9 -> 0.9.10
Date: Thu, 31 May 2018 20:29:03 +0000
Message-ID: <41289.c393669242@nixpkgs.nixlore.dev>
In-Reply-To: <41289@nixpkgs.nixlore.dev>
References: <41289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41289#issuecomment-393669242
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41289&attempt_id=bf67b10c-a9cf-46f7-89a2-71dc01f60324)

Attempted: libunistring

Partial log (click to expand)
```
cannot build derivation '/nix/store/1dblyg4k23kdybz27bfd88l34h9nhv9d-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/0wkkb6jky4djv0wz2kfhnkvax6bg2a5q-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/g4viji59f0dq1gc864ska5zg2rvbpic5-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/qpwsj7wdcl1jqd3ckyx03c56fi29m7bm-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/61jmqyy4p65f2cki2z66djqjr7y7h71y-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/9aa6n0kczn8rlwc3xk87ggn133aydjg9-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/g0ilk4f1297xwgmfgj3f10gjydpf21f9-clang-wrapper-5.0.2.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/mnjs1cmxqmw3lhlflg6j81bpcmqrds9d-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/2sa2y8lj6084f2gl2yyxsb2pl8ar52m1-libunistring-0.9.10.drv': 3 dependencies couldn't be built
error: build of '/nix/store/2sa2y8lj6084f2gl2yyxsb2pl8ar52m1-libunistring-0.9.10.drv' failed
```

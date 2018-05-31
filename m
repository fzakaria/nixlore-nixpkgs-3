From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: 3.0.4 -> 3.0.5
Date: Thu, 31 May 2018 12:44:41 +0000
Message-ID: <41302.c393517976@nixpkgs.nixlore.dev>
In-Reply-To: <41302@nixpkgs.nixlore.dev>
References: <41302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41302#issuecomment-393517976
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41302&attempt_id=d8c97dc7-1dc4-41eb-b206-1512052981dc)

Attempted: bison

Partial log (click to expand)
```
cannot build derivation '/nix/store/g4viji59f0dq1gc864ska5zg2rvbpic5-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/qpwsj7wdcl1jqd3ckyx03c56fi29m7bm-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/61jmqyy4p65f2cki2z66djqjr7y7h71y-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/9aa6n0kczn8rlwc3xk87ggn133aydjg9-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/g0ilk4f1297xwgmfgj3f10gjydpf21f9-clang-wrapper-5.0.2.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/mnjs1cmxqmw3lhlflg6j81bpcmqrds9d-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/64ysf0kcgnxg75w1f7vxmddckb561xva-gnum4-1.4.18.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/h5kp23xz233rqzmn5jd77fnb7kqrznxp-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/3yj0c1simdc2wb8vh1x8cs531virpwgz-bison-3.0.5.drv': 4 dependencies couldn't be built
error: build of '/nix/store/3yj0c1simdc2wb8vh1x8cs531virpwgz-bison-3.0.5.drv' failed
```

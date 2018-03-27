From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl{,1_1_0} update (1.0.2o, 1.1.0h)
Date: Tue, 27 Mar 2018 20:36:47 +0000
Message-ID: <37931.c376666516@nixpkgs.nixlore.dev>
In-Reply-To: <37931@nixpkgs.nixlore.dev>
References: <37931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37931#issuecomment-376666516
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37931&attempt_id=c452fe0a-42cf-40f2-b305-a436639d5adf)

Attempted: openssl, openssl_1_1_0

Partial log (click to expand)
```
cannot build derivation '/nix/store/gf9sbbrpg9xamdc93fzx11dqv07kmn7h-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/6zi95nkkn3b8z0qs2j4ybpskzd8cpjka-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/y7j66q4fcx91ad4izbp912sx33bvy2s3-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/ri9wvwmpj3cfbahasj41gsnvz3nd8m2g-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/h5mjw2f2kl1y7avlc4ymwgn8iv0mmlg8-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/hqr53njszabzpqx7y5ybdr0h7cjyhj8a-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/0ca4p6skqi685nq24514ydhrjgd7x5lg-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/m9z4qsr085rlrjjj1c74zb1k8cq0jy68-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/85gn4hgbr8brzc6lg135chh2yvz5gvfr-openssl-1.1.0h.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/85gn4hgbr8brzc6lg135chh2yvz5gvfr-openssl-1.1.0h.drv', '/nix/store/m9z4qsr085rlrjjj1c74zb1k8cq0jy68-openssl-1.0.2o.drv' failed
```

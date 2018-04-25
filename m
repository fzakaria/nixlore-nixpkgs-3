From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: change texinfo bootstrap handling; texinfo, bash: simplify expressions
Date: Wed, 25 Apr 2018 21:47:56 +0000
Message-ID: <39457.c384445016@nixpkgs.nixlore.dev>
In-Reply-To: <39457@nixpkgs.nixlore.dev>
References: <39457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39457#issuecomment-384445016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39457&attempt_id=9a1867e7-33ed-4a79-a5bd-f55f88065742)

Attempted: bash, stdenv, texinfo

Partial log (click to expand)
```
cannot build derivation '/nix/store/9rxd4vadq9phracax87yr2fc1rqii4vk-gnutar-1.30.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/w0yv7xq6bwss4vxd30mblh4fixgyv9av-lzip-1.20.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1n6dfh61v8v0x2p7hisfzdrvpm7ncc32-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/b9xgicjhkj81d69i4lmvxldc0z7r8xiw-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/cnblzq5c9a37xxb16nyq06hx3splic3w-ed-1.14.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6k0km0ki04pbbdap6f2753anlfharwca-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/73m8kwcy34cplxj9kdz025ymcndj07dw-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/zl4x9fa11sfrr7ncs0bfsm68hjylmyj4-patch-2.7.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rssddc8xsirpjfplk47dbnpfq350vl6d-stdenv-linux.drv': 26 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/f0v8bjw4cwr4mgqgx5j2ysfpdsb3y44l-texinfo-6.5.drv', '/nix/store/rssddc8xsirpjfplk47dbnpfq350vl6d-stdenv-linux.drv', '/nix/store/zlnk2cynwbvx4h4ql6mw1lw4biwx1p4v-bash-4.4-p19.drv' failed
```

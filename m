From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: 1.6.1 -> 1.7.0
Date: Fri, 23 Mar 2018 00:19:10 +0000
Message-ID: <37668.c375499381@nixpkgs.nixlore.dev>
In-Reply-To: <37668@nixpkgs.nixlore.dev>
References: <37668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37668#issuecomment-375499381
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37668&attempt_id=abd993aa-86f6-4759-a0d0-1525c304f2fd)

Attempted: libvpx

Partial log (click to expand)
```
cannot build derivation '/nix/store/74kgci97zavy7fzx4cf30wks1qxlyh6p-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/nlspq6gqiyrnb4zsck8p95z8836aihc1-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/s5msi93ilda7cxdzi7aphcyvx0zdg7yp-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/c4wnq2pr74pdrc23zsldigwhi3j6p555-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/5vlcaim8bhl5dwfxwmycr2jigsy1yyad-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/hzgmmr4qbr4zw5gbi6gxzla0iv9c66mz-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/gcr6i5v7hcn4z8xj0nvz5yzlslmx40jk-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/q01m97s82z1q3sasrp0y1y5sx9spmcxf-yasm-1.3.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/sdiwnanpdxnwx87pkpb9lg88cqihl2rv-libvpx-1.7.0.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/sdiwnanpdxnwx87pkpb9lg88cqihl2rv-libvpx-1.7.0.drv' failed
```

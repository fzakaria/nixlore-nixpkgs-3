From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: simplify a bit using shadowing
Date: Sun, 05 Aug 2018 21:47:11 +0000
Message-ID: <44517.c410550486@nixpkgs.nixlore.dev>
In-Reply-To: <44517@nixpkgs.nixlore.dev>
References: <44517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44517#issuecomment-410550486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44517&attempt_id=c633f6db-76cf-41ce-b8fc-5e6f4ebb8c35)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/vgmfwqgm4qj7ajvc7h7p40h6cb6gsddq-gnutar-1.30.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qqcsy0vhngjbmb5iar0y3g2mg1d3is8c-lzip-1.20.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/458g3kn6gpa44nxzrxij3zr00dni8wy4-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/7n7n02w5jsiqy9xqw3z051kiahcqy5k1-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/qqfxj7pq5zp62i68dwmga1fx0kcj25nw-ed-1.14.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jjp6gs7bhnzih0krsj7ipqlbrdyldyg0-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nj6z0djp0c5dla9p3ma441c2vi9aizs3-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/nzcipyzlj248hsh0s7qkvydypkwkl734-patch-2.7.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/i7acxqcdsvkj5c9ywhwijpsjzldlhg8z-stdenv-linux.drv': 26 dependencies couldn't be built
error: build of '/nix/store/i7acxqcdsvkj5c9ywhwijpsjzldlhg8z-stdenv-linux.drv' failed
```

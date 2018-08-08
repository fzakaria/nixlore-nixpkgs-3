From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin: fix Libsystem compatibility for macOS 10.14
Date: Wed, 08 Aug 2018 22:47:13 +0000
Message-ID: <43140.c411577795@nixpkgs.nixlore.dev>
In-Reply-To: <43140@nixpkgs.nixlore.dev>
References: <43140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43140#issuecomment-411577795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43140&attempt_id=2561ed1a-9577-4cd5-91a4-71b19e90caf2)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/r8bf63l8pmlk3g2zpykz686amdvnsckl-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/dlx8s2bigxfn5dvvh4xxcr6l6ny9iwpc-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ik355xisz4czp29lzplfwg262r21r9ng-ed-1.14.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bfkcjhfk08jq33283n2zk72ld78fkppc-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gz86cspcdi8zm02hbjcg8154v94cayci-libtool-2.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2ibgx3fdckqa4k2yhi5v1s8rx1h8l0jp-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/5xy8xbqc5x3pb5di30cnvgip8h39wcqg-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/2sdfyrjyv72gkkdvvzsbi8a7mjja94sn-patch-2.7.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/4q4lm6425mzlckhd3glcy968wbcr233i-stdenv-linux.drv': 26 dependencies couldn't be built
error: build of '/nix/store/4q4lm6425mzlckhd3glcy968wbcr233i-stdenv-linux.drv' failed
```

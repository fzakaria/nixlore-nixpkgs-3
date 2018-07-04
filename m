From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: 5.13.0 -> 5.13.2
Date: Wed, 04 Jul 2018 20:36:06 +0000
Message-ID: <42768.c402555619@nixpkgs.nixlore.dev>
In-Reply-To: <42768@nixpkgs.nixlore.dev>
References: <42768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42768#issuecomment-402555619
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42768&attempt_id=2a3d7dea-7141-43cf-ad24-5ff9d2f5903e)

Attempted: tests.plasma5

Partial log (click to expand)
```
cannot build derivation '/nix/store/frqwfw0qapcfn2q6jjbg3hhwp0fbpncr-system-units.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/j4l2xyrji90yacqp4rjl0sw5ipg56byw-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/l0cimyfn2m319g0hhcwi95gmanhsrvw5-etc.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/y7wrwpnpm9qsnxwi0hpps411av6gjphv-nixos-system-machine-18.09.git.e35744a.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/0nlwczkpg7f3xr8qkw43n7bfr0jhl9ww-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sblj42fmrxis6dfvpprsm3b2s5f15hv0-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/acvb5m7wn5pkalsjmwlp2wcd31gaadd2-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/mw41z3sh6x5fxgxqjdhp3s4r2dnjf6v6-nixos-test-driver-plasma5.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lpnrgm38mv9fdjy4f1wkxkq5l0phfc87-vm-test-run-plasma5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/lpnrgm38mv9fdjy4f1wkxkq5l0phfc87-vm-test-run-plasma5.drv' failed
```

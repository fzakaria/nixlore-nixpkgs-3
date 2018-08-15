From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.git-annex-adapter: fix build
Date: Wed, 15 Aug 2018 23:34:57 +0000
Message-ID: <45061.c413372783@nixpkgs.nixlore.dev>
In-Reply-To: <45061@nixpkgs.nixlore.dev>
References: <45061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45061#issuecomment-413372783
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45061&attempt_id=59b40f74-8e86-43d9-adac-ee3937c60d4c)

Attempted: python3Packages.git-annex-adapter

Partial log (click to expand)
```
  /nix/store/8qd7jmm2vzxs73apmrl09w2vh9019ina-python3.6-git-annex-adapter-0.2.0.drv
building '/nix/store/f1xpaa9aib0qim6czqwji58ywlqqdrq0-0b60b4577528b309f6ac9d47b55a00dbda9850ea.patch.drv'...

trying https://github.com/alpernebbi/git-annex-adapter/commit/0b60b4577528b309f6ac9d47b55a00dbda9850ea.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   939    0   939    0     0   5216      0 --:--:-- --:--:-- --:--:--  5216
fixed-output derivation produced path '/nix/store/570596rigl5dcr8xxl7ia1rb145x6l3w-0b60b4577528b309f6ac9d47b55a00dbda9850ea.patch' with sha256 hash '0z608hpmyzv1mm01dxr7d6bi1hc77h4yafghkynmv99ijgnm1qk7' instead of the expected hash '0yh66gial6bx7kbl7s7lkzljnkpgvgr8yahqqcq9z76d0w752did'
cannot build derivation '/nix/store/8qd7jmm2vzxs73apmrl09w2vh9019ina-python3.6-git-annex-adapter-0.2.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8qd7jmm2vzxs73apmrl09w2vh9019ina-python3.6-git-annex-adapter-0.2.0.drv' failed
```

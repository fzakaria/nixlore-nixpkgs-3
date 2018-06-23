From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sklearn-deap: init at 0.2.2
Date: Sat, 23 Jun 2018 16:31:39 +0000
Message-ID: <42372.c399691092@nixpkgs.nixlore.dev>
In-Reply-To: <42372@nixpkgs.nixlore.dev>
References: <42372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42372#issuecomment-399691092
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42372&attempt_id=1f440255-33e0-4d09-aabd-1d8b0823857a)

Attempted: python3Packages.sklearn-deap

Partial log (click to expand)
```
building of '/nix/store/xhm9zglcyc8z69fcdg15f3ly544qzkvx-gfortran-7.3.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/bjzi95hl25maf7bkmfdr0jv64k41rnwb-gfortran-wrapper-7.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lxixi44dg5xhmw63dkb9lbn76434s15i-openblas-0.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w91zmi3f6927kfjlbpwp3lhf578pz860-python3.6-numpy-1.14.5.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8irjda5zw2mzgm4ngncaya2zci6vh2ai-python3.6-matplotlib-2.2.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/icg3i8p8l9jd5bj1yimmnf8hhfwsskls-python3.6-scipy-1.1.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ifn95ja5war3k2zrqrkdq0fdxdm29yns-python3.6-deap-1.2.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/m7vk6dn9z29wqncvcf0nzyxlzb4v7f7h-python3.6-scikit-learn-0.19.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/bs9ib09j495vgrg52r9q62h2mihjx9fy-python3.6-sklearn-deap-0.2.2.drv': 4 dependencies couldn't be built
error: build of '/nix/store/bs9ib09j495vgrg52r9q62h2mihjx9fy-python3.6-sklearn-deap-0.2.2.drv' failed
```

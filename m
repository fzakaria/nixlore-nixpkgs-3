From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.seekpath: init at 1.8.1
Date: Sat, 23 Jun 2018 17:03:07 +0000
Message-ID: <42335.c399693383@nixpkgs.nixlore.dev>
In-Reply-To: <42335@nixpkgs.nixlore.dev>
References: <42335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42335#issuecomment-399693383
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42335&attempt_id=3ad18af3-7a42-4984-916e-6a19732c967a)

Attempted: python2.pkgs.seekpath, python3.pkgs.seekpath

Partial log (click to expand)
```
building of '/nix/store/xhm9zglcyc8z69fcdg15f3ly544qzkvx-gfortran-7.3.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/bjzi95hl25maf7bkmfdr0jv64k41rnwb-gfortran-wrapper-7.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lxixi44dg5xhmw63dkb9lbn76434s15i-openblas-0.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hq4f07plsj7xkbva0z9ncfzq818gr5ia-python2.7-numpy-1.14.5.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/w91zmi3f6927kfjlbpwp3lhf578pz860-python3.6-numpy-1.14.5.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/w6an1j4w4m9wkvwsplkvvnlr1psj7w6y-python2.7-spglib-1.10.3.65.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/68wwsfxd8l9rk8gslic0ia1i9993mi51-python3.6-spglib-1.10.3.65.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3p5v02sm7saqndsximfl19dlj935yi3q-python2.7-seekpath-1.8.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/mf2xjmrzqsf0p726lxagrgbr6g1g5f7k-python3.6-seekpath-1.8.1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/3p5v02sm7saqndsximfl19dlj935yi3q-python2.7-seekpath-1.8.1.drv', '/nix/store/mf2xjmrzqsf0p726lxagrgbr6g1g5f7k-python3.6-seekpath-1.8.1.drv' failed
```

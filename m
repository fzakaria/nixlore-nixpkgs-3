From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Mon, 23 Jul 2018 05:40:05 +0000
Message-ID: <43833.c406945021@nixpkgs.nixlore.dev>
In-Reply-To: <43833@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#issuecomment-406945021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43833&attempt_id=cb7b8228-e106-445a-9a4e-8f6fd992fb1e)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/50km5pasf32vbwqjdigkf7w854qhg2rh-gnutar-1.30.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4dh1i3fwhnnyck9wci0pysyqk9dwjd63-lzip-1.20.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/168acg6rmyc2kinhhdvi5hcyiq5gbsga-binutils-wrapper-2.30.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/9v26rjhvyn8f24wrlnqkpynnb2vbyl80-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/r3bdaibp74d29xcjl3rpdd5y2dyaa7sh-ed-1.14.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/g7q1081k4qhdl5311f02md6j31cn5zyd-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/n9690vdw3jp9h02swkjk0701wmfdymw2-gcc-wrapper-7.3.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/q75xr1635yvahm329dkskf0ysbx6zxf9-patch-2.7.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xhi7flcdr7ycj15my0wsw540vi2sxn0q-stdenv-linux.drv': 26 dependencies couldn't be built
error: build of '/nix/store/xhi7flcdr7ycj15my0wsw540vi2sxn0q-stdenv-linux.drv' failed
```

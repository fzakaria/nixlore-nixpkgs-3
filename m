From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses6: 20171125 -> 6.1
Date: Tue, 20 Feb 2018 21:05:23 +0000
Message-ID: <34477.c367118967@nixpkgs.nixlore.dev>
In-Reply-To: <34477@nixpkgs.nixlore.dev>
References: <34477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34477#issuecomment-367118967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34477&attempt_id=61a26870-02ae-422b-889b-9a685e37e191)

Partial log (click to expand)
```
cannot build derivation '/nix/store/7m6fmhzaklm1sxbi8g680kjgx4m5h5aj-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/jiynvdgmrln6a3sxgyjrqcmr1wr94xay-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/dr0lw9cx1g3p51cva3gjmx797h8mg4vv-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/ilw8h51xwwkbvbgcdn641fm04zqb4pn7-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/ma591lxdgimqcr6wgwcym0zx77h5li97-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/2a4aks9m8ra2r3yf97rlb8nc9wb27b2q-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/3pzmx7dyj9r27alj4ib3ddl6g3mjiljz-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nf75b6d1ala2bxl388fc4f4jr3q9xm67-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/z8qk7iz95zjgi9577vxbi1r0r1vinksy-ncurses-6.1.drv': 4 dependencies couldn't be built
error: build of '/nix/store/z8qk7iz95zjgi9577vxbi1r0r1vinksy-ncurses-6.1.drv' failed
```

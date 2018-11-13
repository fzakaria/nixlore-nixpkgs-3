From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: add ctest support to setup hook
Date: Tue, 13 Nov 2018 21:23:10 +0000
Message-ID: <50323.c438442052@nixpkgs.nixlore.dev>
In-Reply-To: <50323@nixpkgs.nixlore.dev>
References: <50323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50323#issuecomment-438442052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50323&attempt_id=144c116f-64e0-40d3-a3c5-a35f38039266)

Attempted: cmake

Partial log (click to expand)
```
cannot build derivation '/nix/store/3xmsnhizm25664h8klhz7bsj55i8pkjb-ps-1003.1-2008.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ix8db15d4h8zc4v4gdlk104cjqpbzg5k-xnu-osx-10.11.6.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/i5bsx5zvy0s4vzf20lkgrzrmih7ihlir-IOKit-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3mpq2g37f62gb2d3gi0fmnznz7qdvg1v-curl-7.62.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/y6l9l1m90pqzxcfk390icp1bz8yw4kxi-configd-osx-10.8.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/svc7m7gvdigj4xn7s7h8cn86aj56a6lz-python-2.7.15.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/yfgd8gisn0jmqcp1fvwm72bsidjlh52v-libxml2-2.9.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/7919r7n2qr6zvlvb1zhm5wdmy3lbdarw-libarchive-3.3.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/rz86a4mpbf1kjdbrkjs459z56iz9dhck-cmake-3.12.1.drv': 9 dependencies couldn't be built
error: build of '/nix/store/rz86a4mpbf1kjdbrkjs459z56iz9dhck-cmake-3.12.1.drv' failed
```

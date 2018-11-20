From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 14:21:28 +0000
Message-ID: <50835.c440289803@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-440289803
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=9c3ee122-101e-4149-ad62-0e2577c139e3)

Attempted: pkgsCross.aarch64-multiplatform.blsd

Partial log (click to expand)
```
cannot build derivation '/nix/store/8g2y6nxrk4i8d6xi3lm0w88ssd5jvs87-zlib-1.2.11-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/13n5mrlcy75xr0irnja80fl34mwdrsf4-go-1.11-aarch64-unknown-linux-gnu.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/gn9qp6l3my96h9c76ldkaq468xi4zsbz-libkrb5-1.15.2-aarch64-unknown-linux-gnu.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/fcszm64r2kqf8vsgrpyixyifkzzykls6-libssh2-1.8.0-aarch64-unknown-linux-gnu.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/qh0zlj7fdglz2vs23mgnnxnvzh8akdf5-nghttp2-1.34.0-aarch64-unknown-linux-gnu.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/cb7awx91fd334kvw975lbq7hi7i4jnxj-curl-7.62.0-aarch64-unknown-linux-gnu.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/8zgg8i5iacqgrqjigr0hq729kdnap6na-govers-20150109-3b5f175-aarch64-unknown-linux-gnu.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/c7vrzdikq11ygy8py2ff3m6hz4dyal1r-libgit2-0.27.7-aarch64-unknown-linux-gnu.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/k0522vhj5xjk6bnkh7gsgm5xmfw4xz9s-blsd-2017-07-27-aarch64-unknown-linux-gnu.drv': 5 dependencies couldn't be built
error: build of '/nix/store/k0522vhj5xjk6bnkh7gsgm5xmfw4xz9s-blsd-2017-07-27-aarch64-unknown-linux-gnu.drv' failed
```

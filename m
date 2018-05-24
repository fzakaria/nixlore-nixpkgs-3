From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-du: 0.1.1 -> 0.1.2
Date: Thu, 24 May 2018 07:13:50 +0000
Message-ID: <41002.c391613241@nixpkgs.nixlore.dev>
In-Reply-To: <41002@nixpkgs.nixlore.dev>
References: <41002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41002#issuecomment-391613241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41002&attempt_id=7bc09ab0-a65f-40ec-b2fc-8d297c25eefd)

Attempted: nix-du

Partial log (click to expand)
```
cannot build derivation '/nix/store/v67iycnnmcypm6wz7fnqxj25iy416jbq-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/90rrma0h3bd991f9s2jpxmxqfknngjdg-rust_crates-io-0.11.0.drv': 27 dependencies couldn't be built
cannot build derivation '/nix/store/qy0z10fypc5vlfm2xliwvn76rv21j9y2-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/qvimgy3kpzxmjar2k9syhj2x49awxsix-rust_git2-curl-0.7.0.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/574z51fj4k24zizbh8sjdkg2vshh7hyf-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/478v5hq0ks6lz0j3sfzwm5h7is510z1c-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/ybbk322h07wawdg7kblkfdpwkl7xv0cd-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/4ks5sarzb45k1zma53qzr70yq2bfwfhq-nix-du-0.1.2-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6868kx51i5s5cc5mng8k1rifqgnji6ss-nix-du-0.1.2.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/6868kx51i5s5cc5mng8k1rifqgnji6ss-nix-du-0.1.2.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: fix equality testing
Date: Wed, 28 Mar 2018 10:21:45 +0000
Message-ID: <37928.c376837057@nixpkgs.nixlore.dev>
In-Reply-To: <37928@nixpkgs.nixlore.dev>
References: <37928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37928#issuecomment-376837057
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37928&attempt_id=d3d6df2f-7229-4021-915b-542d93f19947)

Attempted: cargo-vendor

Partial log (click to expand)
```
cannot build derivation '/nix/store/d4p4dx7rr51h4wq18m6njq1an18250pc-rust_git2-0.6.8.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/vc4jvsxwc4gh9ggjlzv3dqin58imqnkj-rust_globset-0.2.1.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/gyb3j1jki33jvb6wn60w0hg6q53biycc-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/vj6jv6n55ilggnp6f0vxxxdr0avqcsq0-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/q60hv43ini1gxq3zrf1a6z364g2i9msx-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/3czb1iinyr9bs0w6jp0cjw2qidngv2na-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/4zc1y8smyf44z42ql422gibh8r05ss4n-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/cm5f69nz3lg6m0lfykp0qb3bsqa84axx-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/9qbrlv0khiqd0f1y7vnffwlrkwlhsqj8-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/9qbrlv0khiqd0f1y7vnffwlrkwlhsqj8-rust_cargo-vendor-0.1.13.drv' failed
```

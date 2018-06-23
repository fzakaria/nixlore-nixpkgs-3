From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-du: 0.1.2 -> 0.2.0
Date: Sat, 23 Jun 2018 12:41:41 +0000
Message-ID: <42395.c399675140@nixpkgs.nixlore.dev>
In-Reply-To: <42395@nixpkgs.nixlore.dev>
References: <42395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42395#issuecomment-399675140
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42395&attempt_id=3a42babd-6d3e-4881-b37e-4d2e9b087b50)

Attempted: nix-du

Partial log (click to expand)
```
cannot build derivation '/nix/store/wi9gj9pzplgz585a1rf5hymh2f5l7f2q-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/xi1k8f35b6v87il22bxgwfwxj9gm4wva-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/wk4z250mlg5mk2nxhafy9m4p43yp25xi-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/3jj7a3avfks29gq7a0wzvakmlg96c1lw-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/4bliqpbx6gdfyb61q4a9kh9a6fs3vngh-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/91hnn1dp1nrqycmn32mja7sdcfks8wkl-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/nrk1i9ziig24vz049l61x65hj3pgb3yp-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/ny8ypahk5jj78j99fajjbqdgkc9a8wzr-nix-du-0.2.0-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5k7w0518kccjgdlbsbx2jl8qghwrpmhm-nix-du-0.2.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/5k7w0518kccjgdlbsbx2jl8qghwrpmhm-nix-du-0.2.0.drv' failed
```

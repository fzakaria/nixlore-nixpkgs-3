From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: init at 0.6.0
Date: Wed, 23 May 2018 01:12:42 +0000
Message-ID: <40922.c391189041@nixpkgs.nixlore.dev>
In-Reply-To: <40922@nixpkgs.nixlore.dev>
References: <40922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40922#issuecomment-391189041
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40922&attempt_id=aecbcaf4-6894-46bb-a586-534cf3b619dc)

Attempted: rust-cbindgen

Partial log (click to expand)
```
cannot build derivation '/nix/store/v67iycnnmcypm6wz7fnqxj25iy416jbq-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/90rrma0h3bd991f9s2jpxmxqfknngjdg-rust_crates-io-0.11.0.drv': 27 dependencies couldn't be built
cannot build derivation '/nix/store/qy0z10fypc5vlfm2xliwvn76rv21j9y2-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/qvimgy3kpzxmjar2k9syhj2x49awxsix-rust_git2-curl-0.7.0.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/574z51fj4k24zizbh8sjdkg2vshh7hyf-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/478v5hq0ks6lz0j3sfzwm5h7is510z1c-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/ybbk322h07wawdg7kblkfdpwkl7xv0cd-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/ryfrvsk30vzfn5033cggfg6zfxw9ipbm-rust-cbindgen-0.6.0-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/58pmffy8nr27d7adas77p5yi938m4kwr-rust-cbindgen-0.6.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/58pmffy8nr27d7adas77p5yi938m4kwr-rust-cbindgen-0.6.0.drv' failed
```

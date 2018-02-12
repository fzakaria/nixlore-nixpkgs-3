From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxipng: init at 1.0.0
Date: Mon, 12 Feb 2018 01:08:52 +0000
Message-ID: <34829.c364808825@nixpkgs.nixlore.dev>
In-Reply-To: <34829@nixpkgs.nixlore.dev>
References: <34829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34829#issuecomment-364808825
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34829&attempt_id=85073ca0-aba4-4812-8cef-f51a8756a42d)

Partial log (click to expand)
```
cannot build derivation '/nix/store/0jribyf3qxfdl60lgpqgnfali7ai95ib-rust_serde_derive-1.0.18.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/kyglwvsprq1in2xnjg6mx9rnccidmy6f-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/49yfi2522frhdq6i8hms6hjndqhv6sik-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/x3nxrrggzq7znif7b32kb3a7f1rz4a49-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/nzrc7j57fzrya5qyl7vqnr1rqhjg40g4-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/m9aq2m4jb4whd51c8jcrhvgp6igwdjqz-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/ir9aw7rf74r0qyxj79wbn3609prgr23c-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/cgda3y846835dwral0vg11qa38wdh26w-oxipng-1.0.0-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6bqirdsd3l6ii9jhbk3s9mgp99bi86zx-oxipng-1.0.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/6bqirdsd3l6ii9jhbk3s9mgp99bi86zx-oxipng-1.0.0.drv' failed
```

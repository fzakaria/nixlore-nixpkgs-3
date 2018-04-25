From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] parity: 1.9.5 -> 1.9.7; parity-beta: 1.10.0 -> 1.10.2
Date: Wed, 25 Apr 2018 15:54:35 +0000
Message-ID: <39111.c384338190@nixpkgs.nixlore.dev>
In-Reply-To: <39111@nixpkgs.nixlore.dev>
References: <39111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39111#issuecomment-384338190
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39111&attempt_id=56193d63-7db6-454e-a7f6-02ff445f8bd4)

Attempted: parity, parity-beta

Partial log (click to expand)
```
cannot build derivation '/nix/store/b0avyqmk1k19zfwlwr7h0whp8lj70ark-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/nxwhad8jrl45v16akn2009ac05xhpnnw-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/rzwpkgxbyaw62965hnnnmlpyr52i4ih4-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/sqlxavai5vf4b6i2j24b2bij98snszbm-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/9298c8mlxvq4w1l8yv8z12vzhmgjsb24-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/asy8n9jry9y57lwqlpg1gkmbp20301mk-parity-1.10.1-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5qfx1bywlaqipx8qjbfrdf31cx6mzdjm-parity-1.9.6-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8sk79422wgkzwz9df2bzxjb3cii9i86w-parity-1.10.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/978sc6j3725n66qy6s2jxbdgwy0hyphd-parity-1.9.6.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/8sk79422wgkzwz9df2bzxjb3cii9i86w-parity-1.10.1.drv', '/nix/store/978sc6j3725n66qy6s2jxbdgwy0hyphd-parity-1.9.6.drv' failed
```

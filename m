From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch-addrlookup: 7 -> 9
Date: Sun, 11 Feb 2018 13:52:07 +0000
Message-ID: <34833.c364753161@nixpkgs.nixlore.dev>
In-Reply-To: <34833@nixpkgs.nixlore.dev>
References: <34833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34833#issuecomment-364753161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34833&attempt_id=ccb6334d-7a21-4fce-af0f-ab15fb7cc501)

Partial log (click to expand)
```
   Compiling compiler_builtins v0.0.0 (file:///build/rustc-1.22.1-src/src/rustc/compiler_builtins_shim)
   Compiling std v0.0.0 (file:///build/rustc-1.22.1-src/src/libstd)
building of '/nix/store/1q00yw9nphvwvxyk6imxny1rk76rwqy1-rustc-1.22.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/i63b6jfgcjz1qkbwsljw4y9vrdsq0qr3-cargo-0.23.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/54gwpxhrss33zvavc8qpv9kvca66ja7j-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4sgr9nibc20a50wqj0m0slhxnb5wsy2d-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y8q9bimsr1wd2g5xf5wgbjvmww16xz3x-emacs-25.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/cy4rqk7y27ryya7yrhaynyis6i6bqv6l-notmuch-0.26.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2mfyfkz94zrajxh55jyafr0pvkv0ff5c-notmuch-addrlookup-9.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2mfyfkz94zrajxh55jyafr0pvkv0ff5c-notmuch-addrlookup-9.drv' failed
```

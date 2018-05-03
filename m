From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] macOS closure-size reduction
Date: Thu, 03 May 2018 21:32:18 +0000
Message-ID: <39940.c386443469@nixpkgs.nixlore.dev>
In-Reply-To: <39940@nixpkgs.nixlore.dev>
References: <39940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39940#issuecomment-386443469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39940&attempt_id=b599cc01-9470-4681-b9ba-283ed6c0a5f7)

Attempted: gettext

The following builds were skipped because they don't evaluate on x86_64-linux: darwin.ICU

Partial log (click to expand)
```
cannot build derivation '/nix/store/74w3l5jb2y8axcc6xrc29qkjpdxa1paf-lzip-1.20.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lcrs2a2n8yrfkhwasjh00rfsc6w1f39f-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/blhw3qns1zkkbvbzcxz7kfkymnylgi5m-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/p5hivm9iiybrifmsjjf70l7l5fp0l4wf-ed-1.14.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8cbsx3djjfpjhmj1pksc8kjp0j8kiwpw-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/j08fpr1zky8hcx83zsx5rvmgiwy9zw9j-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/98sidgvmb6p08qxfg2nvksn8zzbfnmvn-patch-2.7.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ir29y382nss1wax6j1dgky5y039naqwc-stdenv-linux.drv': 24 dependencies couldn't be built
cannot build derivation '/nix/store/1vcz1wsczm02pqdzi0hficiqx4v7algh-gettext-0.19.8.drv': 3 dependencies couldn't be built
error: build of '/nix/store/1vcz1wsczm02pqdzi0hficiqx4v7algh-gettext-0.19.8.drv' failed
```

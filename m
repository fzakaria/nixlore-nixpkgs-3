From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix androidndk "ensure unaffected test"
Date: Wed, 01 Aug 2018 19:54:51 +0000
Message-ID: <44308.c409700939@nixpkgs.nixlore.dev>
In-Reply-To: <44308@nixpkgs.nixlore.dev>
References: <44308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44308#issuecomment-409700939
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44308&attempt_id=d197778c-b08c-42d4-b723-947391f5a791)

Attempted: libgcrypt, libtasn1, llvm, lzip

The following builds were skipped because they don't evaluate on x86_64-darwin: libapparmor

Partial log (click to expand)
```
cannot build derivation '/nix/store/r1rvpl4lv152ifyxckp7rigyqxrnnvlw-clang-wrapper-5.0.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hv591wazwjliw4g3d9fcidlq8zccjz90-stdenv-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/kl4yk0ymlqw1pffm90p08wb5a01q01g0-gettext-0.19.8.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/874270p99dp8r1ih53q3m5cmdl22kzha-perl-5.24.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/v755l3wjq4hgs5y5r4vmy6q27a8i6vfz-libgpg-error-1.28.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hgr9cmkh1s551cg83cknf75591g9wjfp-texinfo-6.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ms3jhllg32k6wjrnp7ckiq5xqaqpdv8j-libgcrypt-1.8.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/x2i69ia40ji2ci3b3x3iikna9hfsjq0j-libtasn1-4.13.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/3xivxsx39hrjkxalsrhms4m5gs47nnb7-lzip-1.20.drv': 2 dependencies couldn't be built
error: build of '/nix/store/3xivxsx39hrjkxalsrhms4m5gs47nnb7-lzip-1.20.drv', '/nix/store/hhjn9j327zxq0z82jarq5zylvj5viva9-llvm-5.0.2.drv', '/nix/store/ms3jhllg32k6wjrnp7ckiq5xqaqpdv8j-libgcrypt-1.8.3.drv', '/nix/store/x2i69ia40ji2ci3b3x3iikna9hfsjq0j-libtasn1-4.13.drv' failed
```

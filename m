From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix androidndk "ensure unaffected test"
Date: Wed, 01 Aug 2018 18:51:41 +0000
Message-ID: <44308.c409683022@nixpkgs.nixlore.dev>
In-Reply-To: <44308@nixpkgs.nixlore.dev>
References: <44308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44308#issuecomment-409683022
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44308&attempt_id=4b70b50b-c063-49c5-979a-48ea42454208)

Attempted: libgcrypt, libtasn1, llvm, lzip

The following builds were skipped because they don't evaluate on x86_64-darwin: libapparmor

Partial log (click to expand)
```
cannot build derivation '/nix/store/fr5pmsnk8ycd4q06gc25f1qfaz7ahrdb-clang-wrapper-5.0.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kpjw1n3cfn0p5z2s5vi5i5f0hqisrr0v-stdenv-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/359hfga8vh43pzgy4jf8p0r169llpcg3-gettext-0.19.8.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/n96cjlk9i1c3lk33ncgbq0p6q4lr8w0b-perl-5.24.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7ry2jl7y763zf0iar8lprzp52l6w90l7-libgpg-error-1.28.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/widp6dpxfkplz88ngm5vpgy1g43i7phf-texinfo-6.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/5nxjm9sgk3wx3sqdp8ck5sb7rfnfgw6i-libgcrypt-1.8.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/3pz93dxlhp79b9n14gcba9rmaagasvk7-libtasn1-4.13.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/k70jbvwznnm3y7lg4k91pwm7bb8qv3f5-lzip-1.20.drv': 2 dependencies couldn't be built
error: build of '/nix/store/3pz93dxlhp79b9n14gcba9rmaagasvk7-libtasn1-4.13.drv', '/nix/store/5nxjm9sgk3wx3sqdp8ck5sb7rfnfgw6i-libgcrypt-1.8.3.drv', '/nix/store/k70jbvwznnm3y7lg4k91pwm7bb8qv3f5-lzip-1.20.drv', '/nix/store/wckjhnfxcp5h1lk4xzjzsp27pjvl4hz0-llvm-5.0.2.drv' failed
```

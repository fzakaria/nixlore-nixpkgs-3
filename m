From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-update: init at 1.5.2
Date: Wed, 16 May 2018 20:38:49 +0000
Message-ID: <40575.c389657700@nixpkgs.nixlore.dev>
In-Reply-To: <40575@nixpkgs.nixlore.dev>
References: <40575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40575#issuecomment-389657700
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40575&attempt_id=b5d2d217-4ad6-4c20-afee-a6ed6f269da8)

Attempted: cargo-update

Partial log (click to expand)
```
cannot build derivation '/nix/store/zgs2qm8zkjp830vsm8qas2qg1lnq7x4y-rust_thread_local-0.3.5.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/xz8sraly1yrx38189f745jp9m3qalj7i-rust_lazysort-0.2.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/80s954471x7pxfijri0r6wbahiim98wg-rust_libgit2-sys-0.6.19.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/63kv3shnwk4d2fpih8znqhrgjyydizlq-rust_regex-0.2.11.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/j29ljyy5a84lglqh15774wdkyvbbdsds-rust_syn-0.13.10.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/p30dak0anxwi0cq3bb0a97avkcdxfz77-rust_url-1.7.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/b7n23946sx2pkw39l2ycn7mdf1ihbw00-rust_git2-0.6.11.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/vkwk6r6wqni2aq0b8d4dfwi429f4kgkx-rust_serde_derive-1.0.55.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/fbm0qs85dz8ql7gdv27cv98szlxngd27-cargo-update-1.5.2.drv': 50 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/fbm0qs85dz8ql7gdv27cv98szlxngd27-cargo-update-1.5.2.drv' failed
```

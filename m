From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termonad: Add wrapper
Date: Tue, 20 Nov 2018 14:47:24 +0000
Message-ID: <50810.c440298463@nixpkgs.nixlore.dev>
In-Reply-To: <50810@nixpkgs.nixlore.dev>
References: <50810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50810#issuecomment-440298463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50810&attempt_id=46a22c5f-d136-4458-9bc6-50934b7147d6)

Attempted: termonad

Partial log (click to expand)
```
cannot link '/nix/store/.links/10viy9vvg9qvp9g8yc96wxy5b05qkd5cy8gfahnl9lpnw72qiwn0' to '/nix/store/1ha0ldfgmxbf2fv0pkwm1hal2vbyknp6-ghc-8.4.4-with-packages/lib/ghc-8.4.4/x86_64-linux-ghc-8.4.4/gi-glib-2.0.17-7nKi1YphhtaFXP1jVQPMk7/GI/GLib/Structs/String.p_hi': No space left on device
cannot link '/nix/store/.links/0d9ccil9cplc4q4552byswajydr3845pv9rn90igimcwl5bfzraf' to '/nix/store/1ha0ldfgmxbf2fv0pkwm1hal2vbyknp6-ghc-8.4.4-with-packages/lib/ghc-8.4.4/x86_64-linux-ghc-8.4.4/tf-random-0.5-BZa4jMFCdGCK8yjkzN18lQ/System/Random/TF.dyn_hi': No space left on device
cannot link '/nix/store/.links/1z9lwfgmifbj5risfi6w6fkv816xn33h6s02i7w2nkbf4r824f7k' to '/nix/store/1ha0ldfgmxbf2fv0pkwm1hal2vbyknp6-ghc-8.4.4-with-packages/lib/ghc-8.4.4/x86_64-linux-ghc-8.4.4/free-5.0.2-9YwOntPoa3ICp0MejrYokl/Control/Alternative/Free/Final.hi': No space left on device
cannot link '/nix/store/.links/01a8gdv1xfxbmcs8x628abvrxl0rg5gc6c87gdyrlcad3l89w85q' to '/nix/store/1ha0ldfgmxbf2fv0pkwm1hal2vbyknp6-ghc-8.4.4-with-packages/lib/ghc-8.4.4/x86_64-linux-ghc-8.4.4/StateVar-1.1.1.1-95mVnsqAWWrCsY5lrWtwY9/libHSStateVar-1.1.1.1-95mVnsqAWWrCsY5lrWtwY9_p.a': No space left on device
cannot link '/nix/store/.links/0ms8z35rbyypld1wnwwv1wfi9lvi04y6pdxxbym8335jkg7zal6q' to '/nix/store/1ha0ldfgmxbf2fv0pkwm1hal2vbyknp6-ghc-8.4.4-with-packages/lib/ghc-8.4.4/x86_64-linux-ghc-8.4.4/gi-gio-2.0.18-96GK5aAuJiKFPWF5P4Swp5/GI/Gio/Objects/SocketControlMessage.hi': No space left on device
cannot link '/nix/store/.links/03k7hdb46bl532szssf3x0siqdy2lajdrkklmhjm2dmqacxddpz5' to '/nix/store/1ha0ldfgmxbf2fv0pkwm1hal2vbyknp6-ghc-8.4.4-with-packages/lib/ghc-8.4.4/x86_64-linux-ghc-8.4.4/blaze-builder-0.4.1.0-CjLn59HtBD2K57iSylQxeq/Blaze/ByteString/Builder/Html/Word.dyn_hi': No space left on device
cannot link '/nix/store/.links/1wnm9drhkl5q3fmsf7305cgg2dh13hhkvjg3mmrzxbz92srckb47' to '/nix/store/1ha0ldfgmxbf2fv0pkwm1hal2vbyknp6-ghc-8.4.4-with-packages/lib/ghc-8.4.4/x86_64-linux-ghc-8.4.4/th-desugar-1.8-K49xPnGHhnaEgW9zVWFfhd/Language/Haskell/TH/Desugar/Match.hi': No space left on device
cannot link '/nix/store/.links/1h10zgpnqax14m06za447ix47v4x3kmn5zh6khwd51mwwclskrha' to '/nix/store/1ha0ldfgmxbf2fv0pkwm1hal2vbyknp6-ghc-8.4.4-with-packages/lib/ghc-8.4.4/ghc-8.4.4/Plugins.dyn_hi': No space left on device
building '/nix/store/55qpr9ajw6xriz8fl8hciyv1bppn66i1-termonad-with-packages-8.4.4.drv'...
/nix/store/xxyvyxw0crnx9fq1dird790a8srb6zis-termonad-with-packages-8.4.4
```

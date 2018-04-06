From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: 0.26 -> 0.26.1
Date: Fri, 06 Apr 2018 18:16:12 +0000
Message-ID: <38516.c379334584@nixpkgs.nixlore.dev>
In-Reply-To: <38516@nixpkgs.nixlore.dev>
References: <38516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38516#issuecomment-379334584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38516&attempt_id=92c4b444-fc07-4f89-9166-42281a27090d)

Attempted: notmuch

Partial log (click to expand)
```
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.24.0-src/src/libproc_macro)
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_const_math)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_ext)
building of '/nix/store/whsyh46wr0zfkw420xcc8ffgahszsd80-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/nfjkyviyyy9ly6hq1pj5wzy6qxmd491n-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bbqaq71xj30lggbbbf6calm3g7g56c02-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0hjhsl89xb2yh8m4w00jk2jg1kbqhjzs-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ffwwyb0wmm22pkcq48j89bhfhaqpdwik-emacs-25.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/q66s46d7fcr0rdjc59a59k55phsznajk-notmuch-0.26.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/q66s46d7fcr0rdjc59a59k55phsznajk-notmuch-0.26.1.drv' failed
```

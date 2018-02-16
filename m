From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: enable pulseaudio by default
Date: Fri, 16 Feb 2018 08:35:46 +0000
Message-ID: <35005.c366173661@nixpkgs.nixlore.dev>
In-Reply-To: <35005@nixpkgs.nixlore.dev>
References: <35005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35005#issuecomment-366173661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35005&attempt_id=dfd0a541-ca04-47d5-a6c8-f484f49fd039)

Partial log (click to expand)
```
   Compiling std v0.0.0 (file:///build/rustc-1.22.1-src/src/libstd)
building of '/nix/store/1vbyjba76gw7jcs9g5sqyb2bxsb0xpln-rustc-1.22.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wjjfbzq8gfxgbd3f426j8syljcqjdsk1-cargo-0.23.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bvngc1qvckx0cm4lbcvjalnzi4bdy4dz-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/mhzclr9bnpg5zgvx7whibbz9zl00hjkg-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pg03jgn06gghqq2m8wdwbi06fpkjakpw-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jwq5d7splqfkb625jgd6fqvfdvpbxn22-adwaita-icon-theme-3.26.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/d25py6zgbj8gwylrm2d6xxdkvdb7vzq3-firefox-unwrapped-58.0.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/wp4s2k5rqdg5mrgp82bn59mivq35yyk8-firefox-58.0.2.drv': 2 dependencies couldn't be built
error: build of '/nix/store/wp4s2k5rqdg5mrgp82bn59mivq35yyk8-firefox-58.0.2.drv' failed
```

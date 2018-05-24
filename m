From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add versions to packages missing it
Date: Thu, 24 May 2018 09:06:31 +0000
Message-ID: <41009.c391643818@nixpkgs.nixlore.dev>
In-Reply-To: <41009@nixpkgs.nixlore.dev>
References: <41009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41009#issuecomment-391643818
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41009&attempt_id=58669147-96bb-4d52-9a5a-4ddb15065d2f)

Attempted: yuicompressor

The following builds were skipped because they don't evaluate on x86_64-darwin: atlassian-cli, okteta, renoise, simgrid

Partial log (click to expand)
```
cannot build derivation '/nix/store/lh4vdysygsjz5sqvy7ggcdf6gwhrzwhq-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ljaq2vqr19sqvz7k0sfry4k1bs0yhcw9-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gmirllb9xrqvqwp0dxcf743yn3rz2fi9-libpng-apng-1.6.34.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ykk5hq7nvb7zilzcaw1gp4qnflmrfg3l-unzip-6.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/501r8iix6ij5aiddq5zw86csc36spib8-which-2.21.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rdwnsmfgb9hr5qnbkqf3ccnbb8248jjf-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/1sqmr9wy3v2pfjh6mn3yhi3pxrl85i1b-freetype-2.9.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/vqy4ba53m18wk10vanxqyrpq63cagpyb-zulu1.8.0_121-8.20.0.5.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/1ciih3283kdy5kk039s8kf6p7ggprrsy-yuicompressor-2.4.8.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/1ciih3283kdy5kk039s8kf6p7ggprrsy-yuicompressor-2.4.8.drv' failed
```

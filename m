From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecell-solver: 4.8.0 -> 4.16.0
Date: Tue, 27 Feb 2018 03:12:24 +0000
Message-ID: <35711.c368732715@nixpkgs.nixlore.dev>
In-Reply-To: <35711@nixpkgs.nixlore.dev>
References: <35711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35711#issuecomment-368732715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35711&attempt_id=36d54439-c034-44a8-8384-ec02bd8a4121)

Partial log (click to expand)
```
builder for '/nix/store/gmr3nxxlgiyy4w56xyzb0al7knxd1hxd-perl-Test-Run-CmdLine-0.0131.drv' failed with exit code 2
cannot build derivation '/nix/store/ika5c2r7xh5nn7frbkanmwlja35wqxca-perl-Test-Run-Plugin-AlternateInterpreters-0.0124.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/icxvg43zsx4dhbz9gjg7jzs3wsc3l6d1-perl-Test-Run-Plugin-BreakOnFailure-v0.0.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yczqg6k4mlgdxc7yxdbfxmblzgb3f181-perl-Test-Run-Plugin-ColorFileVerdicts-0.0124.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9ndvhlkcwsny3sfnk05difqid6rdk0vw-perl-Test-Run-Plugin-ColorSummary-0.0202.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4mwzklr43gph3khdwhblf1k2z7fj916l-perl-Test-Run-Plugin-TrimDisplayedFilenames-0.0125.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8g8jax5b1jn3l2dwmkiigrapa0x695av-perl-Task-Test-Run-AllPlugins-0.0105.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/ji376slmvs0zsdln5l1jbp06drdci2vj-perl-Task-FreecellSolver-Testing-v0.0.10.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/v78ndpzqbr9xf6gh71vb3jnb407kwj38-freecell-solver-4.16.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/v78ndpzqbr9xf6gh71vb3jnb407kwj38-freecell-solver-4.16.0.drv' failed
```

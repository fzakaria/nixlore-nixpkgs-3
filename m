From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moka-icon-theme: 5.3.6 -> 5.4.0, faba-icon-theme: 2016-09-13 -> 4.3
Date: Fri, 29 Jun 2018 16:44:55 +0000
Message-ID: <42308.c401410275@nixpkgs.nixlore.dev>
In-Reply-To: <42308@nixpkgs.nixlore.dev>
References: <42308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42308#issuecomment-401410275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42308&attempt_id=7d5d8119-8b89-4847-847d-75949398a7d9)

Attempted: arc-icon-theme, faba-icon-theme, faba-mono-icons, moka-icon-theme

Partial log (click to expand)
```
Running custom install script '/build/source/meson/post_install.py'
Failed to run install script '/build/source/meson/post_install.py'
FAILED: meson-install
/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3.6m /nix/store/qvlzjb8p7g93lpylrpiwg4sfgsmkagm8-meson-0.46.1/bin/meson --internal install /build/source/build/meson-private/install.dat
ninja: build stopped: subcommand failed.
builder for '/nix/store/lryq5wsj451dqsjq638n3y4ga38szwxz-faba-icon-theme-4.3.drv' failed with exit code 1
cannot build derivation '/nix/store/29xlcdvdll0427qzh4r5zvisw1hp2mxl-moka-icon-theme-5.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3hv9v98wzfk3yyz3ybl4c61s1bgwl4j2-arc-icon-theme-2016-11-22.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hm9dbms71f2sdari4yklydkb1cmb91an-faba-mono-icons-2016-04-30.drv': 1 dependencies couldn't be built
error: build of '/nix/store/29xlcdvdll0427qzh4r5zvisw1hp2mxl-moka-icon-theme-5.4.0.drv', '/nix/store/3hv9v98wzfk3yyz3ybl4c61s1bgwl4j2-arc-icon-theme-2016-11-22.drv', '/nix/store/hm9dbms71f2sdari4yklydkb1cmb91an-faba-mono-icons-2016-04-30.drv', '/nix/store/lryq5wsj451dqsjq638n3y4ga38szwxz-faba-icon-theme-4.3.drv' failed
```

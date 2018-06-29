From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moka-icon-theme: 5.3.6 -> 5.4.0, faba-icon-theme: 2016-09-13 -> 4.3
Date: Fri, 29 Jun 2018 15:14:50 +0000
Message-ID: <42308.c401385323@nixpkgs.nixlore.dev>
In-Reply-To: <42308@nixpkgs.nixlore.dev>
References: <42308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42308#issuecomment-401385323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42308&attempt_id=d5b4a7e8-5771-42f9-870e-0d672831b1c2)

Attempted: faba-icon-theme, moka-icon-theme, arc-icon-theme, faba-mono-icons

Partial log (click to expand)
```
FAILED: meson-install
/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3.6m /nix/store/qvlzjb8p7g93lpylrpiwg4sfgsmkagm8-meson-0.46.1/bin/meson --internal install /build/source/build/meson-private/install.dat
ninja: build stopped: subcommand failed.
builder for '/nix/store/lryq5wsj451dqsjq638n3y4ga38szwxz-faba-icon-theme-4.3.drv' failed with exit code 1
100 64.3M  100 64.3M    0     0  1156k      0  0:00:56  0:00:56 --:--:--  917k
unpacking source archive /build/v5.4.0.tar.gz
cannot build derivation '/nix/store/29xlcdvdll0427qzh4r5zvisw1hp2mxl-moka-icon-theme-5.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3hv9v98wzfk3yyz3ybl4c61s1bgwl4j2-arc-icon-theme-2016-11-22.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hm9dbms71f2sdari4yklydkb1cmb91an-faba-mono-icons-2016-04-30.drv': 1 dependencies couldn't be built
error: build of '/nix/store/29xlcdvdll0427qzh4r5zvisw1hp2mxl-moka-icon-theme-5.4.0.drv', '/nix/store/3hv9v98wzfk3yyz3ybl4c61s1bgwl4j2-arc-icon-theme-2016-11-22.drv', '/nix/store/hm9dbms71f2sdari4yklydkb1cmb91an-faba-mono-icons-2016-04-30.drv', '/nix/store/lryq5wsj451dqsjq638n3y4ga38szwxz-faba-icon-theme-4.3.drv' failed
```

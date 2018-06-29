From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moka-icon-theme: 5.3.6 -> 5.4.0, faba-icon-theme: 2016-09-13 -> 4.3
Date: Fri, 29 Jun 2018 15:10:22 +0000
Message-ID: <42308.c401384091@nixpkgs.nixlore.dev>
In-Reply-To: <42308@nixpkgs.nixlore.dev>
References: <42308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42308#issuecomment-401384091
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42308&attempt_id=b3fa6598-0c2e-459c-b7ad-2c1b5c541ea4)

Attempted: arc-icon-theme, faba-mono-icons, moka-icon-theme

Partial log (click to expand)
```
Installing subdir /build/source/Moka to /nix/store/pjirdkjd5r7160yk34dj19yl4w1137b4-moka-icon-theme-5.4.0/share/icons/Moka
Running custom install script '/build/source/meson/post_install.py'
Failed to run install script '/build/source/meson/post_install.py'
FAILED: meson-install
/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3.6m /nix/store/qvlzjb8p7g93lpylrpiwg4sfgsmkagm8-meson-0.46.1/bin/meson --internal install /build/source/build/meson-private/install.dat
ninja: build stopped: subcommand failed.
builder for '/nix/store/7yp3g5yhfh7q01aigm1wbrls9in8qkn5-moka-icon-theme-5.4.0.drv' failed with exit code 1
cannot build derivation '/nix/store/yl48mgs3k0l75w90ng3q1va5v7s4hbqv-arc-icon-theme-2016-11-22.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lgkp1mmk2hrmbmyppzp1sz7h092ys4wk-faba-mono-icons-2016-04-30.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7yp3g5yhfh7q01aigm1wbrls9in8qkn5-moka-icon-theme-5.4.0.drv', '/nix/store/lgkp1mmk2hrmbmyppzp1sz7h092ys4wk-faba-mono-icons-2016-04-30.drv', '/nix/store/yl48mgs3k0l75w90ng3q1va5v7s4hbqv-arc-icon-theme-2016-11-22.drv' failed
```

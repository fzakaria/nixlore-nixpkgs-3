From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moka-icon-theme: 5.3.6 -> 5.4.0, faba-icon-theme: 2016-09-13 -> 4.3
Date: Fri, 29 Jun 2018 14:55:23 +0000
Message-ID: <42308.c401379584@nixpkgs.nixlore.dev>
In-Reply-To: <42308@nixpkgs.nixlore.dev>
References: <42308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42308#issuecomment-401379584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42308&attempt_id=64f3f8e0-fed5-4275-a88a-4807b455728f)

Attempted: arc-icon-theme, faba-mono-icons, moka-icon-theme

Partial log (click to expand)
```
Installing subdir /build/source/Moka to /nix/store/kl5mf2ilvr7v0aagxmj4g9vj217ha6dr-moka-icon-theme-5.4.0/share/icons/Moka
Running custom install script '/build/source/meson/post_install.py'
Failed to run install script '/build/source/meson/post_install.py'
FAILED: meson-install
/nix/store/bypq8sfxwrzn5c9zpa03vif4vb8ly2kk-python3-3.6.5/bin/python3.6m /nix/store/456pjs8lg6ng0wyzsf0ksi5dd1j59c3c-meson-0.46.1/bin/meson --internal install /build/source/build/meson-private/install.dat
ninja: build stopped: subcommand failed.
builder for '/nix/store/0ba7hri4jn2v6q9r9qpm7kqcc5x4kb27-moka-icon-theme-5.4.0.drv' failed with exit code 1
cannot build derivation '/nix/store/7ja693g650a7wih96vvjadlxrcs6ibx4-arc-icon-theme-2016-11-22.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/98pskgr09zw2bclh8xa2fb6cak7j51an-faba-mono-icons-2016-04-30.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0ba7hri4jn2v6q9r9qpm7kqcc5x4kb27-moka-icon-theme-5.4.0.drv', '/nix/store/7ja693g650a7wih96vvjadlxrcs6ibx4-arc-icon-theme-2016-11-22.drv', '/nix/store/98pskgr09zw2bclh8xa2fb6cak7j51an-faba-mono-icons-2016-04-30.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moka-icon-theme: 5.3.6 -> 5.4.0, faba-icon-theme: 2016-09-13 -> 4.3
Date: Fri, 29 Jun 2018 16:45:48 +0000
Message-ID: <42308.c401410502@nixpkgs.nixlore.dev>
In-Reply-To: <42308@nixpkgs.nixlore.dev>
References: <42308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42308#issuecomment-401410502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42308&attempt_id=d31d37d2-a13d-4672-a565-7e1cd895d3ae)

Attempted: faba-icon-theme, moka-icon-theme, arc-icon-theme, faba-mono-icons

Partial log (click to expand)
```
Running custom install script '/build/source/meson/post_install.py'
Failed to run install script '/build/source/meson/post_install.py'
FAILED: meson-install
/nix/store/bypq8sfxwrzn5c9zpa03vif4vb8ly2kk-python3-3.6.5/bin/python3.6m /nix/store/456pjs8lg6ng0wyzsf0ksi5dd1j59c3c-meson-0.46.1/bin/meson --internal install /build/source/build/meson-private/install.dat
ninja: build stopped: subcommand failed.
builder for '/nix/store/kaizvv50pslpard7ybil0vb20ia475ph-faba-icon-theme-4.3.drv' failed with exit code 1
cannot build derivation '/nix/store/kmc092yi536m0cpjy9ikgp04qwjdg4vl-moka-icon-theme-5.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dwavlifk1hnx2fwwf9965fqwshx7kr79-arc-icon-theme-2016-11-22.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rjvjzr6d9iwg3r7c7q2jcg0cpnl4vdns-faba-mono-icons-2016-04-30.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dwavlifk1hnx2fwwf9965fqwshx7kr79-arc-icon-theme-2016-11-22.drv', '/nix/store/kaizvv50pslpard7ybil0vb20ia475ph-faba-icon-theme-4.3.drv', '/nix/store/kmc092yi536m0cpjy9ikgp04qwjdg4vl-moka-icon-theme-5.4.0.drv', '/nix/store/rjvjzr6d9iwg3r7c7q2jcg0cpnl4vdns-faba-mono-icons-2016-04-30.drv' failed
```

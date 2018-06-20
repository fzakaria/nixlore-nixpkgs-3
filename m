From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moka-icon-theme: 5.3.6 -> 5.4.0, faba-icon-theme: 2016-09-13 -> 4.3
Date: Wed, 20 Jun 2018 21:33:06 +0000
Message-ID: <42308.c398904555@nixpkgs.nixlore.dev>
In-Reply-To: <42308@nixpkgs.nixlore.dev>
References: <42308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42308#issuecomment-398904555
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42308&attempt_id=4dc151ae-3aca-407f-913f-7a1a19219243)

Attempted: moka-icon-theme

Partial log (click to expand)
```
install flags: install
[0/1] Installing files.
Installing subdir /build/source/Moka to /nix/store/216vkwnhp6nhxhy1nf3lazfxh3g35s46-moka-icon-theme-5.4.0/share/icons/Moka
Running custom install script '/build/source/meson/post_install.py'
Failed to run install script '/build/source/meson/post_install.py'
FAILED: meson-install
/nix/store/f9blpha8fjrvvrrws3pqkh9ans3i5889-python3-3.6.5/bin/python3.6m /nix/store/92dfk649i4g3kplsqqmz0b58mywkhxkl-meson-0.46.1/bin/meson --internal install /build/source/build/meson-private/install.dat
ninja: build stopped: subcommand failed.
builder for '/nix/store/9x0x9q0146k0ivcqn2vjwdh8x0q1gmpm-moka-icon-theme-5.4.0.drv' failed with exit code 1
error: build of '/nix/store/9x0x9q0146k0ivcqn2vjwdh8x0q1gmpm-moka-icon-theme-5.4.0.drv' failed
```

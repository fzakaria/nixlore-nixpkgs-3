From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moka-icon-theme: 5.3.6 -> 5.4.0, faba-icon-theme: 2016-09-13 -> 4.3
Date: Wed, 20 Jun 2018 21:32:48 +0000
Message-ID: <42308.c398904487@nixpkgs.nixlore.dev>
In-Reply-To: <42308@nixpkgs.nixlore.dev>
References: <42308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42308#issuecomment-398904487
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42308&attempt_id=18ec65fb-3a67-4d2a-b539-85d31eeabddd)

Attempted: moka-icon-theme

Partial log (click to expand)
```
install flags: install
[0/1] Installing files.
Installing subdir /build/source/Moka to /nix/store/w5nv3m9qm6l23hvs09iplv8sw5abwjdp-moka-icon-theme-5.4.0/share/icons/Moka
Running custom install script '/build/source/meson/post_install.py'
Failed to run install script '/build/source/meson/post_install.py'
FAILED: meson-install
/nix/store/yxzy33fw61kj9ljk30i5qyjrv3pax0kc-python3-3.6.5/bin/python3.6m /nix/store/sywfpl9a25hjpm1224jrkrdyxsr2lcxl-meson-0.46.1/bin/meson --internal install /build/source/build/meson-private/install.dat
ninja: build stopped: subcommand failed.
builder for '/nix/store/kh2rz3dkn8g9m03l8lx6n2wd2rbszkvc-moka-icon-theme-5.4.0.drv' failed with exit code 1
error: build of '/nix/store/kh2rz3dkn8g9m03l8lx6n2wd2rbszkvc-moka-icon-theme-5.4.0.drv' failed
```

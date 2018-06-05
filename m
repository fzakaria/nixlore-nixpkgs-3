From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: 3.0.1 -> 3.0.3
Date: Tue, 05 Jun 2018 19:28:39 +0000
Message-ID: <41483.c394831455@nixpkgs.nixlore.dev>
In-Reply-To: <41483@nixpkgs.nixlore.dev>
References: <41483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41483#issuecomment-394831455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41483&attempt_id=3a00478d-0edb-47be-b7e1-819eeb705d52)

Attempted: vlc, vlc_qt5

Partial log (click to expand)
```
copying path '/nix/store/5ync7h99g0w2s7c9xgfvm3lpmmw8fnq4-qtsvg-5.10.1' from 'https://cache.nixos.org'...
copying path '/nix/store/0imyhyw0p2zzn3p066dd1031fcqshwlc-qtbase-5.10.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/z7l8xmnkgpfih7aw26cpdipncmvq8hb6-qtsvg-5.10.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/mb4s3liamva75dyl19g2lgzvipk584cy-qtx11extras-5.10.1' from 'https://cache.nixos.org'...
100   106    0   106    0     0     28      0 --:--:--  0:00:03 --:--:--    28
100 23.7M  100 23.7M    0     0  5659k      0  0:00:04  0:00:04 --:--:--  115M
copying path '/nix/store/11dwqz8j96mixpqp58ljz26m8r8m4biy-qtsvg-5.10.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3rhwy2gmrr4lk390jqb0msld3w9ff9w6-qtx11extras-5.10.1-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/w1mzasiw7x6whhvxw2aysgzk2y3jyjxs-vlc-3.0.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/w1mzasiw7x6whhvxw2aysgzk2y3jyjxs-vlc-3.0.3.drv' failed
```

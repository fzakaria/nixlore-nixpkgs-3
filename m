From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gmic_krita_qt: Init at 2.3.6
Date: Fri, 28 Sep 2018 12:34:52 +0000
Message-ID: <47442.c425421393@nixpkgs.nixlore.dev>
In-Reply-To: <47442@nixpkgs.nixlore.dev>
References: <47442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47442#issuecomment-425421393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47442&attempt_id=7f0594c9-f901-4855-a2a5-69756cfcbcb4)

Attempted: gmic-qt

Partial log (click to expand)
```
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   122    0   122    0     0    326      0 --:--:-- --:--:-- --:--:--   326
100 37.2M    0 37.2M    0     0  12.5M      0 --:--:--  0:00:02 --:--:-- 16.6M
unpacking source archive /build/v.2.3.6.tar.gz
fixed-output derivation produced path '/nix/store/fzlsair6andvfw8dlydn6yjv33sb8ps9-source' with sha256 hash '1yg9ri3n07drv8gz4x0mn39ryi801ibl26jaza47m19ma893m8fi' instead of the expected hash '0f69r460lyfb021m7bs8s4rxa3png51cbp1izywsy3sprjd1s57p'
copying path '/nix/store/rixcz5yr1km9li6glb1d4n50jfpihfdj-kio-5.50.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/3sa1z6znh5q74j0n9gfm7lbz6b59dfh7-krita-4.1.1' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/fwl6wsdjhpj9ydk643p71x13mldf84fw-gmic-qt-2.3.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fwl6wsdjhpj9ydk643p71x13mldf84fw-gmic-qt-2.3.6.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zafiro-icons: init at 0.7.2
Date: Tue, 20 Nov 2018 16:01:32 +0000
Message-ID: <50844.c440326196@nixpkgs.nixlore.dev>
In-Reply-To: <50844@nixpkgs.nixlore.dev>
References: <50844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50844#issuecomment-440326196
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50844&attempt_id=ff3a8ab9-f994-4bfd-a22f-1bcde055cebb)

Attempted: zafiro-icons

Partial log (click to expand)
```

trying https://github.com/zayronxio/zafiro-icons/archive/v0.7.2.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   130    0   130    0     0    442      0 --:--:-- --:--:-- --:--:--   442
100 1377k  100 1377k    0     0   931k      0  0:00:01  0:00:01 --:--:-- 2197k
unpacking source archive /private/tmp/nix-build-source.drv-0/v0.7.2.tar.gz
fixed-output derivation produced path '/nix/store/qb40kmxbnri3n65vxpsr7qd0g1jh1kl5-source' with sha256 hash '1d70ixy20b7rk4hczx2wmyaa2d57rxj9mdsi0ryrc2ibgs5vqrvf' instead of the expected hash '1rs3wazmvidlkig5q7x1n9nz7jhfq18wps3wsplax9zcdy0hv248'
cannot build derivation '/nix/store/is9hwl9hs50hd7qrspghamsh3ax52pvx-zafiro-icons-0.7.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/is9hwl9hs50hd7qrspghamsh3ax52pvx-zafiro-icons-0.7.2.drv' failed
```

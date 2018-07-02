From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moka-icon-theme: 5.3.6 -> 5.4.0, faba-icon-theme: 2016-09-13 -> 4.3
Date: Mon, 02 Jul 2018 20:47:03 +0000
Message-ID: <42308.c401929831@nixpkgs.nixlore.dev>
In-Reply-To: <42308@nixpkgs.nixlore.dev>
References: <42308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42308#issuecomment-401929831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42308&attempt_id=f835ed3a-dca4-4157-99f0-4fab9129a384)

Attempted: faba-icon-theme, moka-icon-theme

Partial log (click to expand)
```

trying https://github.com/snwh/moka-icon-theme/archive/v5.4.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   128    0   128    0     0    246      0 --:--:-- --:--:-- --:--:--   245
100 64.3M    0 64.3M    0     0  10.1M      0 --:--:--  0:00:06 --:--:-- 12.9M
unpacking source archive /private/tmp/nix-build-source.drv-0/v5.4.0.tar.gz
fixed-output derivation produced path '/nix/store/qzihrn9q458jsdp2gjl6nc1y70zs3qg2-source' with sha256 hash '166wanxa4azqff6h0cw0n98c3gc4zlvjynmigz8v7cq5d4s7jg9h' instead of the expected hash '015l02im4mha5z91dbchxf6xkp66d346bg3xskwg0rh3lglhjsrd'
cannot build derivation '/nix/store/4q0zv94f4bcf9qyr9xlfdjdjcgm0ds5z-moka-icon-theme-5.4.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4q0zv94f4bcf9qyr9xlfdjdjcgm0ds5z-moka-icon-theme-5.4.0.drv' failed
```

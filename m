From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numix-icon-theme: 2017-12-25 -> 18.07.17
Date: Mon, 20 Aug 2018 15:14:59 +0000
Message-ID: <45387.c414353314@nixpkgs.nixlore.dev>
In-Reply-To: <45387@nixpkgs.nixlore.dev>
References: <45387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45387#issuecomment-414353314
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45387&attempt_id=db9ef4c4-7716-4dcb-8150-902558a0510d)

Attempted: numix-icon-theme

Partial log (click to expand)
```

trying https://github.com/numixproject/numix-icon-theme/archive/18.07.17.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   139    0   139    0     0    727      0 --:--:-- --:--:-- --:--:--   727
100 4312k    0 4312k    0     0  2994k      0 --:--:--  0:00:01 --:--:-- 3779k
unpacking source archive /private/tmp/nix-build-source.drv-0/18.07.17.tar.gz
fixed-output derivation produced path '/nix/store/r8ixwr3kvmbbjnry91xk261fbd41m3q1-source' with sha256 hash '06xzl932k7w82yrziclrsm2yqsjdzd8gz2px709kbmxpil40zvax' instead of the expected hash '0clh55kmhc52d33dfm2c6h3lg6ddfh8a088ir9lv1camn9kj55bd'
cannot build derivation '/nix/store/za7bw47giymv47r2kq99z9gqm7rw5bxa-numix-icon-theme-18.07.17.drv': 1 dependencies couldn't be built
error: build of '/nix/store/za7bw47giymv47r2kq99z9gqm7rw5bxa-numix-icon-theme-18.07.17.drv' failed
```

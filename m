From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] picard-tools: 2.18.14 -> 2.18.17
Date: Tue, 27 Nov 2018 13:06:00 +0000
Message-ID: <50647.c442051262@nixpkgs.nixlore.dev>
In-Reply-To: <50647@nixpkgs.nixlore.dev>
References: <50647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50647#issuecomment-442051262
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50647&attempt_id=ec3cd53a-e334-4297-92b1-2b8cbc0a5c24)

Attempted: picard-tools

Partial log (click to expand)
```
building '/nix/store/425s694hav43w5jjh9d261h12p8ffrsi-picard.jar.drv'...

trying https://github.com/broadinstitute/picard/releases/download/2.18.17/picard.jar
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   600    0   600    0     0   2298      0 --:--:-- --:--:-- --:--:--  2298
100 14.7M  100 14.7M    0     0  5908k      0  0:00:02  0:00:02 --:--:-- 9653k
fixed-output derivation produced path '/nix/store/12k9yyf5373a621xmcck3aqjphaygd22-picard.jar' with sha256 hash '0ks7ymrjfya5h77hp0bqyipzdri0kf97c8wks32nvwkj821687zm' instead of the expected hash '0n8p9yygz1d29ivkykrgm4iid3xx6r9c1y1mz74y73cj75myfmm8'
cannot build derivation '/nix/store/y3ahhzfgj4rc3i465nn3283xxji2r5xj-picard-tools-2.18.17.drv': 1 dependencies couldn't be built
error: build of '/nix/store/y3ahhzfgj4rc3i465nn3283xxji2r5xj-picard-tools-2.18.17.drv' failed
```

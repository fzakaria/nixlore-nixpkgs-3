From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] picard-tools: 2.18.14 -> 2.18.17
Date: Tue, 27 Nov 2018 13:07:00 +0000
Message-ID: <50647.c442051575@nixpkgs.nixlore.dev>
In-Reply-To: <50647@nixpkgs.nixlore.dev>
References: <50647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50647#issuecomment-442051575
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50647&attempt_id=b65b42a3-8175-4f1d-aaa7-f6ba0ce8c28f)

Attempted: picard-tools

Partial log (click to expand)
```
building '/nix/store/03hm1798pzlwjk5r04yinqasl2r894sb-picard.jar.drv'...

trying https://github.com/broadinstitute/picard/releases/download/2.18.17/picard.jar
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   600    0   600    0     0   4444      0 --:--:-- --:--:-- --:--:--  4444
100 14.7M  100 14.7M    0     0   730k      0  0:00:20  0:00:20 --:--:--  719k
fixed-output derivation produced path '/nix/store/12k9yyf5373a621xmcck3aqjphaygd22-picard.jar' with sha256 hash '0ks7ymrjfya5h77hp0bqyipzdri0kf97c8wks32nvwkj821687zm' instead of the expected hash '0n8p9yygz1d29ivkykrgm4iid3xx6r9c1y1mz74y73cj75myfmm8'
cannot build derivation '/nix/store/fn24iyi78161w32qmsdjbdqbcq61rcrg-picard-tools-2.18.17.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fn24iyi78161w32qmsdjbdqbcq61rcrg-picard-tools-2.18.17.drv' failed
```

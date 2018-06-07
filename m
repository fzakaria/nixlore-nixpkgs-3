From: "rened" <rened@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [WIP] julia 0.7
Date: Thu, 07 Jun 2018 08:51:24 +0000
Message-ID: <41499.c395344212@nixpkgs.nixlore.dev>
In-Reply-To: <41499@nixpkgs.nixlore.dev>
References: <41499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41499#issuecomment-395344212
X-GitHub-Login: rened
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hitting the next hash in 87d233c:
```
trying https://raw.githubusercontent.com/JuliaLang/julia/v0.7.0-alpha/deps/patches/llvm-6.0.0_D27296-libssp.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1592  100  1592    0     0   7075      0 --:--:-- --:--:-- --:--:--  7075
fixed-output derivation produced path '/nix/store/3y1jcfr1gywx4smp3p690y38dilmxdy4-llvm-6.0.0_D27296-libssp.patch' with sha256 hash '1c0hpcrn29gqkinkzhri8d486g05744r4pp0sw2yfc7mlhv8wc1v' instead of the expected hash '06z8rsg050mzr5qfgz53zz1cky203m4cswcs9l1v7n6vywns9ym5'
cannot build derivation '/nix/store/7jsz933dy0smz3gmqv92pajqmj6a2hyy-llvm-6.0.0.drv': 1 dependencies couldn't be built
```

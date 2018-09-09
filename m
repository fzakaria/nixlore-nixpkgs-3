From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix idris gcc builds on darwin and disable broken package
Date: Sun, 09 Sep 2018 02:59:48 +0000
Message-ID: <46410.c419687123@nixpkgs.nixlore.dev>
In-Reply-To: <46410@nixpkgs.nixlore.dev>
References: <46410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46410#issuecomment-419687123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46410&attempt_id=ffab6000-0b74-4320-804c-546df65e3b32)

Attempted: idrisPackages.curses, idrisPackages.eternal, idrisPackages.mhd, idrisPackages.recursion_schemes, idrisPackages.html, idrisPackages.config

Partial log (click to expand)
```
copying path '/nix/store/95aghk5w9va395yh1aisywcnij2hcrch-idris-webgl-2017-05-08' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/4ppzghcyrm0wd7adcgby1nhq23px6z84-idris-containers-2017-09-10' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/ci3fsikji6g12lwbm8x17wcy5ixzb2m6-idris-html-2017-04-23' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/lvrq3fimh8ycvj7qif8c6mlg9ib5xaxv-idris-config-2017-11-06' from 'https://nix-cache.s3.amazonaws.com'...
/nix/store/l0ifi3y805qjhlz9xna8i429lkgizchc-idris-curses-2017-10-12
/nix/store/kc0f96lf6bjfbf443vznpikxkmrgnfvf-idris-eternal-2018-07-02
/nix/store/vk1x1nm6iv5ql7j6gs32abcm6m9lhsk0-idris-mhd-2016-04-22
/nix/store/hxl3ql7jfd2iaja3hv3s3a4li8izs0i6-idris-recursion_schemes-2018-01-19
/nix/store/ci3fsikji6g12lwbm8x17wcy5ixzb2m6-idris-html-2017-04-23
/nix/store/lvrq3fimh8ycvj7qif8c6mlg9ib5xaxv-idris-config-2017-11-06
```

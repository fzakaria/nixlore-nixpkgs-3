From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idrisPackages.bi: 2018-01-17 -> 2018-06-25
Date: Tue, 26 Jun 2018 19:31:46 +0000
Message-ID: <42621.c400435147@nixpkgs.nixlore.dev>
In-Reply-To: <42621@nixpkgs.nixlore.dev>
References: <42621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42621#issuecomment-400435147
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42621&attempt_id=f4bca915-906d-43de-9a37-a061e3688545)

Attempted: idrisPackages.bi

Partial log (click to expand)
```
432 |   let (p1, p2p3) = soAndSo $ eqToSo noov
    |   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ ...
When checking right hand side of noOverlapSound with expected type
        Either (Le (unsigned (base + ofs1) + sz1) (unsigned (base + ofs2)))
               (Le (unsigned (base + ofs2) + sz2) (unsigned (base + ofs1)))

No such variable Data.So.So

builder for '/nix/store/kq6vg10478naamd3dahy1x2wmr0mvq6j-bi-2018-06-25.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/kq6vg10478naamd3dahy1x2wmr0mvq6j-bi-2018-06-25.drv' failed
```

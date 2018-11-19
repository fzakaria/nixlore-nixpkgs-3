From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdupes: 1.11 -> 1.11.1
Date: Mon, 19 Nov 2018 14:02:46 +0000
Message-ID: <50725.c439902584@nixpkgs.nixlore.dev>
In-Reply-To: <50725@nixpkgs.nixlore.dev>
References: <50725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50725#issuecomment-439902584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50725&attempt_id=c123b491-6cb0-407f-a834-918292e1fd51)

Attempted: jdupes

Partial log (click to expand)
```

trying https://github.com/jbruchon/jdupes/archive/v1.11.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   124    0   124    0     0    541      0 --:--:-- --:--:-- --:--:--   541
100 71663    0 71663    0     0  98982      0 --:--:-- --:--:-- --:--:-- 98982
unpacking source archive /build/v1.11.1.tar.gz
fixed-output derivation produced path '/nix/store/bld5mfjb82sc50xywm78927h388kc8w3-source' with sha256 hash '1yg7071lwl561s7r0qrnfx45z3ny8gjfrxpx0dbyhv3ywiac5kw8' instead of the expected hash '0biw6c1bxv7bf9s64ia96a3fcw353f2y1g59s0amm3l7vl720dfb'
cannot build derivation '/nix/store/cv148gv3irhjxwickpi8cqnv6kk6s51w-jdupes-1.11.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/cv148gv3irhjxwickpi8cqnv6kk6s51w-jdupes-1.11.1.drv' failed
```

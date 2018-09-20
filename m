From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdupes: 1.10.2 -> 1.10.4
Date: Thu, 20 Sep 2018 19:29:40 +0000
Message-ID: <47040.c423304577@nixpkgs.nixlore.dev>
In-Reply-To: <47040@nixpkgs.nixlore.dev>
References: <47040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47040#issuecomment-423304577
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47040&attempt_id=5be16b40-cb6c-400a-8a4f-c79667f0e43c)

Attempted: jdupes

Partial log (click to expand)
```

trying https://github.com/jbruchon/jdupes/archive/v1.10.4.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   124    0   124    0     0     27      0 --:--:--  0:00:04 --:--:--    27
100 75323    0 75323    0     0  14322      0 --:--:--  0:00:05 --:--:--  143k
unpacking source archive /private/tmp/nix-build-source.drv-0/v1.10.4.tar.gz
fixed-output derivation produced path '/nix/store/bg84rgdnd20ysaxnx9avfr8wlv8da7f4-source' with sha256 hash '03a2jxv634xy5qwjrk784k3y3pd8f94pndf5m84yg2y7i8dvppnk' instead of the expected hash '06fhkw4gkv702k72k71yii3gv1mgdymy4irq30a58iyyakbbcfy8'
cannot build derivation '/nix/store/1z5s1bcvaal8m0m3d50qlr8wlxqahpm3-jdupes-1.10.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1z5s1bcvaal8m0m3d50qlr8wlxqahpm3-jdupes-1.10.4.drv' failed
```

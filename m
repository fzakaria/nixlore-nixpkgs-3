From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdupes: 1.10.2 -> 1.10.4
Date: Thu, 20 Sep 2018 19:28:04 +0000
Message-ID: <47040.c423304051@nixpkgs.nixlore.dev>
In-Reply-To: <47040@nixpkgs.nixlore.dev>
References: <47040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47040#issuecomment-423304051
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47040&attempt_id=d9c81f60-9c2c-499f-b2fa-a189a01d3527)

Attempted: jdupes

Partial log (click to expand)
```

trying https://github.com/jbruchon/jdupes/archive/v1.10.4.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   124    0   124    0     0   1252      0 --:--:-- --:--:-- --:--:--  1252
100 75323    0 75323    0     0   401k      0 --:--:-- --:--:-- --:--:--  401k
unpacking source archive /build/v1.10.4.tar.gz
fixed-output derivation produced path '/nix/store/bg84rgdnd20ysaxnx9avfr8wlv8da7f4-source' with sha256 hash '03a2jxv634xy5qwjrk784k3y3pd8f94pndf5m84yg2y7i8dvppnk' instead of the expected hash '06fhkw4gkv702k72k71yii3gv1mgdymy4irq30a58iyyakbbcfy8'
cannot build derivation '/nix/store/wzlsxa9f1z14dvqramcfpv2mb8y7d7a8-jdupes-1.10.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wzlsxa9f1z14dvqramcfpv2mb8y7d7a8-jdupes-1.10.4.drv' failed
```

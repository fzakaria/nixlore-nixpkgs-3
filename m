From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdupes: 1.9 -> 1.10.1
Date: Thu, 26 Apr 2018 11:34:23 +0000
Message-ID: <39543.c384607972@nixpkgs.nixlore.dev>
In-Reply-To: <39543@nixpkgs.nixlore.dev>
References: <39543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39543#issuecomment-384607972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39543&attempt_id=42c5f586-e3a2-491a-94a7-907896e2105b)

Attempted: jdupes

Partial log (click to expand)
```

trying https://github.com/jbruchon/jdupes/archive/v1.10.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   124    0   124    0     0   1227      0 --:--:-- --:--:-- --:--:--  1240
100 73819  100 73819    0     0   431k      0 --:--:-- --:--:-- --:--:--  431k
unpacking source archive /build/v1.10.1.tar.gz
fixed-output derivation produced path '/nix/store/4crvc0adwxl3qysc2i7jpdp4v3i1n6sp-source' with sha256 hash '04qj1igiy9fysylspvn78spk4l2x1jvzy8fvdp2gyasvkf5zgfl0' instead of the expected hash '06y1njw8h64753r2cqb3vrs345bfj8dkls2fkj17hrw9gi8p1p0v'
cannot build derivation '/nix/store/02i6jxavnc7z92r7azam8vcq7h8zil47-jdupes-1.10.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/02i6jxavnc7z92r7azam8vcq7h8zil47-jdupes-1.10.1.drv' failed
```

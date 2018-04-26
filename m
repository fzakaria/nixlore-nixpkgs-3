From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdupes: 1.9 -> 1.10.1
Date: Thu, 26 Apr 2018 19:16:10 +0000
Message-ID: <39543.c384759080@nixpkgs.nixlore.dev>
In-Reply-To: <39543@nixpkgs.nixlore.dev>
References: <39543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39543#issuecomment-384759080
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39543&attempt_id=dfbf05c8-0a2e-4c67-96aa-37fe026930f8)

Attempted: jdupes

Partial log (click to expand)
```

trying https://github.com/jbruchon/jdupes/archive/v1.10.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   124    0   124    0     0    234      0 --:--:-- --:--:-- --:--:--   234
100 73819    0 73819    0     0  26687      0 --:--:--  0:00:02 --:--:-- 33058
unpacking source archive /build/v1.10.1.tar.gz
fixed-output derivation produced path '/nix/store/4crvc0adwxl3qysc2i7jpdp4v3i1n6sp-source' with sha256 hash '04qj1igiy9fysylspvn78spk4l2x1jvzy8fvdp2gyasvkf5zgfl0' instead of the expected hash '06y1njw8h64753r2cqb3vrs345bfj8dkls2fkj17hrw9gi8p1p0v'
cannot build derivation '/nix/store/mqmxpwwkz2nwbdy2w6rcdad3rcw9nnhf-jdupes-1.10.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/mqmxpwwkz2nwbdy2w6rcdad3rcw9nnhf-jdupes-1.10.1.drv' failed
```

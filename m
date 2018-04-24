From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdupes: 1.9 -> 1.10
Date: Tue, 24 Apr 2018 20:23:23 +0000
Message-ID: <39434.c384067367@nixpkgs.nixlore.dev>
In-Reply-To: <39434@nixpkgs.nixlore.dev>
References: <39434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39434#issuecomment-384067367
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39434&attempt_id=8eb0cd42-f5d1-496c-a1a4-7355320ec560)

Attempted: jdupes

Partial log (click to expand)
```

trying https://github.com/jbruchon/jdupes/archive/v1.10.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   122    0   122    0     0    247      0 --:--:-- --:--:-- --:--:--   247
100 73801  100 73801    0     0  62649      0  0:00:01  0:00:01 --:--:--  158k
unpacking source archive /build/v1.10.tar.gz
fixed-output derivation produced path '/nix/store/nnmgy9h31yfmvxywf1b9gx9dz5r3yyfh-source' with sha256 hash '0zm7iczlc11cvjzlarg09gn5z3rd282xgf1iw739i8vwm4ahpvym' instead of the expected hash '11anlfgssiykfzi3xg7r7kgni15y74ag2b5d5j2kawsa3kb166vf'
cannot build derivation '/nix/store/lg087m97bq2a2xkpvcgx2cy95jxd6flj-jdupes-1.10.drv': 1 dependencies couldn't be built
error: build of '/nix/store/lg087m97bq2a2xkpvcgx2cy95jxd6flj-jdupes-1.10.drv' failed
```

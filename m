From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdupes: 1.9 -> 1.10
Date: Tue, 24 Apr 2018 20:23:20 +0000
Message-ID: <39434.c384067351@nixpkgs.nixlore.dev>
In-Reply-To: <39434@nixpkgs.nixlore.dev>
References: <39434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39434#issuecomment-384067351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39434&attempt_id=006f98c9-0cda-4f96-b1c2-22ac1bd69d85)

Attempted: jdupes

Partial log (click to expand)
```

trying https://github.com/jbruchon/jdupes/archive/v1.10.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   122    0   122    0     0   1232      0 --:--:-- --:--:-- --:--:--  1244
100 73801  100 73801    0     0   375k      0 --:--:-- --:--:-- --:--:--  375k
unpacking source archive /build/v1.10.tar.gz
fixed-output derivation produced path '/nix/store/nnmgy9h31yfmvxywf1b9gx9dz5r3yyfh-source' with sha256 hash '0zm7iczlc11cvjzlarg09gn5z3rd282xgf1iw739i8vwm4ahpvym' instead of the expected hash '11anlfgssiykfzi3xg7r7kgni15y74ag2b5d5j2kawsa3kb166vf'
cannot build derivation '/nix/store/d13lf07fp6x3nw101zjqsw080df59pad-jdupes-1.10.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/d13lf07fp6x3nw101zjqsw080df59pad-jdupes-1.10.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdupes: 1.9 -> 1.10
Date: Tue, 24 Apr 2018 20:27:09 +0000
Message-ID: <39434.c384068564@nixpkgs.nixlore.dev>
In-Reply-To: <39434@nixpkgs.nixlore.dev>
References: <39434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39434#issuecomment-384068564
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39434&attempt_id=e929b0be-9b0c-46db-8cf2-56676573b3fa)

Attempted: jdupes

Partial log (click to expand)
```

trying https://github.com/jbruchon/jdupes/archive/v1.10.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   122    0   122    0     0    108      0 --:--:--  0:00:01 --:--:--   108
100 73801  100 73801    0     0  36088      0  0:00:02  0:00:02 --:--:--  164k
unpacking source archive /private/tmp/nix-build-source.drv-0/v1.10.tar.gz
fixed-output derivation produced path '/nix/store/nnmgy9h31yfmvxywf1b9gx9dz5r3yyfh-source' with sha256 hash '0zm7iczlc11cvjzlarg09gn5z3rd282xgf1iw739i8vwm4ahpvym' instead of the expected hash '11anlfgssiykfzi3xg7r7kgni15y74ag2b5d5j2kawsa3kb166vf'
cannot build derivation '/nix/store/ghzi1n5zrp76xkjb3dj00z0c3fxcpw5m-jdupes-1.10.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ghzi1n5zrp76xkjb3dj00z0c3fxcpw5m-jdupes-1.10.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.sumo: init at 1.0.9 ( And other packages that sumo depends on)
Date: Wed, 01 Aug 2018 15:02:08 +0000
Message-ID: <43260.c409606438@nixpkgs.nixlore.dev>
In-Reply-To: <43260@nixpkgs.nixlore.dev>
References: <43260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43260#issuecomment-409606438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43260&attempt_id=411552df-7f1a-44a0-9991-a416ec7b4386)

Attempted: python2.pkgs.sumo, python3.pkgs.sumo

Partial log (click to expand)
```

trying https://github.com/SMTG-UCL/sumo/archive/v1.0.9.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   121    0   121    0     0    311      0 --:--:-- --:--:-- --:--:--   311
100 11.3M  100 11.3M    0     0  7406k      0  0:00:01  0:00:01 --:--:-- 11.6M
unpacking source archive /build/v1.0.9.tar.gz
cannot build derivation '/nix/store/1w172m9zvpxlgldaw7dr9zpbirzww04d-python2.7-sumo-1.0.9.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ag783ikscqwlcb35z91p1c45b74fjfwg-python3.6-sumo-1.0.9.drv': 3 dependencies couldn't be built
error: build of '/nix/store/1w172m9zvpxlgldaw7dr9zpbirzww04d-python2.7-sumo-1.0.9.drv', '/nix/store/ag783ikscqwlcb35z91p1c45b74fjfwg-python3.6-sumo-1.0.9.drv' failed
```

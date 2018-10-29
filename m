From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hypothesis: 3.79.3 -> 3.81.0
Date: Mon, 29 Oct 2018 17:30:40 +0000
Message-ID: <49393.c434003569@nixpkgs.nixlore.dev>
In-Reply-To: <49393@nixpkgs.nixlore.dev>
References: <49393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49393#issuecomment-434003569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49393&attempt_id=4f14605e-938e-43dd-9417-69720ec18cd1)

Attempted: python2Packages.hypothesis, python3Packages.hypothesis, python2Packages.pytest, python3Packages.pytest

Partial log (click to expand)
```
cannot build derivation '/nix/store/8m38j2x563fpkhv22m4vgarq7h0acnn8-python3.7-mock-2.0.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/yv4rkgkf5178wm0pzy18zrn3vfd909f6-python2.7-hypothesis-3.81.0.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/pkrn5kdhbwsh4ci8zjc55zfdg115nlrc-python3.7-pytest-3.9.2.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/nrz8wwcqsbcmxphc4iq9s3ldcjh9b73z-python3.7-apipkg-1.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/7x2pnznr2piznj4800pm8zfminvbsqfb-python3.7-flaky-3.1.0.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/nx8lqnf6fx23km92cwyg1jdq0djx3y0i-python3.7-pytest-forked-0.2.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/v1v6d7lawd3l1jjhcy2cgwz4jy0n9ghb-python3.7-execnet-1.4.1.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/pim97ks8mgqhqrgprznqwcmhl2c1h04n-python3.7-pytest-xdist-1.23.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/xy5m993xc8w8a8ifam4np27nykjxi11l-python3.7-hypothesis-3.81.0.drv': 14 dependencies couldn't be built
error: build of '/nix/store/jfj3793apw3kh2bm0xi7jfz4wfafpfd5-python2.7-pytest-3.9.2.drv', '/nix/store/pkrn5kdhbwsh4ci8zjc55zfdg115nlrc-python3.7-pytest-3.9.2.drv', '/nix/store/xy5m993xc8w8a8ifam4np27nykjxi11l-python3.7-hypothesis-3.81.0.drv', '/nix/store/yv4rkgkf5178wm0pzy18zrn3vfd909f6-python2.7-hypothesis-3.81.0.drv' failed
```

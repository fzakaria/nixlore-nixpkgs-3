From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pytest-flake8: 1.0.0 -> 1.0.1
Date: Wed, 02 May 2018 13:15:26 +0000
Message-ID: <39815.c385973680@nixpkgs.nixlore.dev>
In-Reply-To: <39815@nixpkgs.nixlore.dev>
References: <39815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39815#issuecomment-385973680
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39815&attempt_id=2e3faa80-9a2d-41c6-b5d0-8601c4e2c715)

Attempted: python2.pkgs.pytest-flake8, python3.pkgs.pytest-flake8, python2.pkgs.keyring, python3.pkgs.keyring, vulnix

Partial log (click to expand)
```

----------- coverage: platform linux, python 3.6.5-final-0 -----------
Coverage HTML written to dir htmlcov

========================= 46 passed in 123.34 seconds ==========================
/nix/store/k89zjy102avd1zyyhrnbwvl471k79irx-python2.7-pytest-flake8-1.0.1
/nix/store/spl64mpm6vr1av27sy48x9qhcfnfmb0x-python3.6-pytest-flake8-1.0.1
/nix/store/6lhx6lvj89axjk0s3281z2l1r4vnjqhh-python2.7-keyring-12.0.1
/nix/store/jcv38h6jwb0z93vsjqavc607pc8bnwdg-python3.6-keyring-12.0.1
/nix/store/qy2v99dv48nlrnihq8d2kffbpzn4l70m-vulnix-1.6.1
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.uarray: init at 0.4
Date: Tue, 27 Nov 2018 20:15:10 +0000
Message-ID: <51080.c442201415@nixpkgs.nixlore.dev>
In-Reply-To: <51080@nixpkgs.nixlore.dev>
References: <51080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51080#issuecomment-442201415
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51080&attempt_id=09ca7a75-fedf-439b-a94a-64dc2f0cb4bf)

Attempted: python2.pkgs.astunparse, python3.pkgs.astunparse, python2.pkgs.nbval, python3.pkgs.nbval, python2.pkgs.multiset, python3.pkgs.multiset, python3.pkgs.matchpy, python2.pkgs.hopcroftkarp, python3.pkgs.hopcroftkarp, python3.pkgs.pytest-mypy, python2.pkgs.perf, python3.pkgs.perf

The following builds were skipped because they don't evaluate on aarch64-linux: python2.pkgs.matchpy, python2.pkgs.uarray, python3.pkgs.uarray

Partial log (click to expand)
```
warning: no previously-included files matching '__pycache__' found under directory '*'
warning: no previously-included files matching '*.py[co]' found under directory '*'
writing manifest file 'pytest_mypy.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
pytestcachePhase
```

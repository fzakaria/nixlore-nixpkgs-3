From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.simplekml: Init at 1.3.1
Date: Wed, 21 Nov 2018 16:14:09 +0000
Message-ID: <50883.c440723078@nixpkgs.nixlore.dev>
In-Reply-To: <50883@nixpkgs.nixlore.dev>
References: <50883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50883#issuecomment-440723078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50883&attempt_id=655ca2ba-7a52-419a-b84c-a8f0900d73c2)

Attempted: pythonPackages.simplekml, python3Packages.simplekml

Partial log (click to expand)
```
writing manifest file 'simplekml.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
cannot link '/nix/store/.links/0awh19lnjp3q2z42jj2a8r8k5ch8in1g4y8bnq061vwcr5rhg7d4' to '/nix/store/5b81riqmyj6lrjkxcp5vc5ry69r6qqmv-python3.7-simplekml-1.3.1/lib/python3.7/site-packages/simplekml/__pycache__/featgeom.cpython-37.pyc': No space left on device
/nix/store/0m6psjq9rx9gpwbb8fhcmvlgq9dwaawv-python2.7-simplekml-1.3.1
/nix/store/5b81riqmyj6lrjkxcp5vc5ry69r6qqmv-python3.7-simplekml-1.3.1
```

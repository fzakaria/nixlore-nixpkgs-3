From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyftgl: fix build
Date: Sun, 23 Sep 2018 20:26:30 +0000
Message-ID: <47232.c423845386@nixpkgs.nixlore.dev>
In-Reply-To: <47232@nixpkgs.nixlore.dev>
References: <47232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47232#issuecomment-423845386
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47232&attempt_id=73de79e6-7dda-4cec-b7e5-657cfa988671)

Attempted: python36Packages.pyftgl, python27Packages.pyftgl

Partial log (click to expand)
```
writing manifest file 'PyFTGL.egg-info/SOURCES.txt'
running build_ext
copying build/lib.macosx-10.10-x86_64-2.7/FTGL.so ->

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/7mha1imy6p2w6ci4rzyrks8my6dj80r8-python3.6-pyftgl-0.4b
/nix/store/irs6ih0bhhpc3ishgga57k5140h5zqlq-python2.7-pyftgl-0.4b
```

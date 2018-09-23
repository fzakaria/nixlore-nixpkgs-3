From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyftgl: fix build
Date: Sun, 23 Sep 2018 20:27:08 +0000
Message-ID: <47232.c423845424@nixpkgs.nixlore.dev>
In-Reply-To: <47232@nixpkgs.nixlore.dev>
References: <47232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47232#issuecomment-423845424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47232&attempt_id=122c9104-ca19-407a-8bc3-a3ab7729ad1c)

Attempted: python36Packages.pyftgl, python27Packages.pyftgl

Partial log (click to expand)
```
copying build/lib.linux-x86_64-3.6/FTGL.cpython-36m-x86_64-linux-gnu.so ->
/nix/store/dlyd8f1r4pdasrsxmx86cgq1gwg1q7kb-python3.6-bootstrapped-pip-18.0/lib/python3.6/site-packages/setuptools/dist.py:398: UserWarning: Normalizing '0.4b' to '0.4b0'
  normalized_version,

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/4bx8wlj0s8l7pg3ybljx3xjpgz0djvk3-python3.6-pyftgl-0.4b
/nix/store/rmqjs95hq8jz6pa51r5jamfp4zzi3w0l-python2.7-pyftgl-0.4b
```

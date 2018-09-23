From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyftgl: fix build
Date: Sun, 23 Sep 2018 20:38:32 +0000
Message-ID: <47232.c423846135@nixpkgs.nixlore.dev>
In-Reply-To: <47232@nixpkgs.nixlore.dev>
References: <47232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47232#issuecomment-423846135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47232&attempt_id=15c3729f-d40e-4b6a-8d16-c3c16acd08a3)

Attempted: python36Packages.pyftgl, python27Packages.pyftgl

Partial log (click to expand)
```
copying build/lib.linux-aarch64-3.6/FTGL.cpython-36m-aarch64-linux-gnu.so ->
/nix/store/f7390ycnp6kv1xmrixqf9r1pxq73k4j5-python3.6-bootstrapped-pip-18.0/lib/python3.6/site-packages/setuptools/dist.py:398: UserWarning: Normalizing '0.4b' to '0.4b0'
  normalized_version,

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/9slqvl0l5g1208pfqfbsdnj95wqszn2h-python3.6-pyftgl-0.4b
/nix/store/5zrrw6lvbnrdkr6705znv33xwshg6hdi-python2.7-pyftgl-0.4b
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.notebook: fix darwin build
Date: Mon, 19 Mar 2018 23:07:53 +0000
Message-ID: <37354.c374416228@nixpkgs.nixlore.dev>
In-Reply-To: <37354@nixpkgs.nixlore.dev>
References: <37354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37354#issuecomment-374416228
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37354&attempt_id=16e355fe-2f5f-4b4b-87db-e39abc9a71da)

Attempted: pythonPackages.notebook

Partial log (click to expand)
```
  Warning)
/nix/store/f8lwnpv7mi69zxhixvl4sp9zi32jyyfz-python2.7-ipython_genutils-0.2.0/lib/python2.7/site-packages/ipython_genutils/tempdir.py:58: Warning: Implicitly cleaning up <ipython_genutils.tempdir.TemporaryDirectory object at 0xffffb4276d10>
  Warning)
/nix/store/f8lwnpv7mi69zxhixvl4sp9zi32jyyfz-python2.7-ipython_genutils-0.2.0/lib/python2.7/site-packages/ipython_genutils/tempdir.py:58: Warning: Implicitly cleaning up <ipython_genutils.tempdir.TemporaryDirectory object at 0xffffb4276810>
  Warning)
/nix/store/f8lwnpv7mi69zxhixvl4sp9zi32jyyfz-python2.7-ipython_genutils-0.2.0/lib/python2.7/site-packages/ipython_genutils/tempdir.py:58: Warning: Implicitly cleaning up <ipython_genutils.tempdir.TemporaryDirectory object at 0xffffb4281c50>
  Warning)
/nix/store/f8lwnpv7mi69zxhixvl4sp9zi32jyyfz-python2.7-ipython_genutils-0.2.0/lib/python2.7/site-packages/ipython_genutils/tempdir.py:58: Warning: Implicitly cleaning up <ipython_genutils.tempdir.TemporaryDirectory object at 0xffffb4281bd0>
  Warning)
/nix/store/rjbnvkq4qyhb7l2xz18363admg6gdr2n-python2.7-notebook-5.4.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sat, 14 Jul 2018 13:23:28 +0000
Message-ID: <42807.c405023560@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#issuecomment-405023560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42807&attempt_id=7c024bc4-c0de-4ad4-879d-a7127c007e7d)

Attempted: python3.pkgs.mxnet

The following builds were skipped because they don't evaluate on x86_64-linux: python2.pkgs.mxnet

Partial log (click to expand)
```
  File "/nix/store/cgsn3d8rq42ijdk3z6lygkrx02msfhiv-python3.6-bootstrapped-pip-10.0.1/lib/python3.6/site-packages/pkg_resources/__init__.py", line 1065, in obtain
    return installer(requirement)
  File "/nix/store/cgsn3d8rq42ijdk3z6lygkrx02msfhiv-python3.6-bootstrapped-pip-10.0.1/lib/python3.6/site-packages/setuptools/dist.py", line 581, in fetch_build_egg
    return cmd.easy_install(req)
  File "/nix/store/cgsn3d8rq42ijdk3z6lygkrx02msfhiv-python3.6-bootstrapped-pip-10.0.1/lib/python3.6/site-packages/setuptools/command/easy_install.py", line 667, in easy_install
    raise DistutilsError(msg)
distutils.errors.DistutilsError: Could not find suitable distribution for Requirement.parse('pytest-runner')
builder for ‘/nix/store/r1dvk3qfxd2pvd5jfp6d67dfjhk9rmh8-python3.6-onnx-1.2.2.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/506lwny36zw3wndjyyrq8bgva7ldqd67-python3.6-mxnet-1.2.0.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/506lwny36zw3wndjyyrq8bgva7ldqd67-python3.6-mxnet-1.2.0.drv’ failed
```

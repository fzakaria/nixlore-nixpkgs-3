From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Mon, 19 Mar 2018 02:13:56 +0000
Message-ID: <37196.c374081561@nixpkgs.nixlore.dev>
In-Reply-To: <37196@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#issuecomment-374081561
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37196&attempt_id=2e57caa9-0e8a-4792-ac13-443155bf89cd)

Attempted: python2Packages.pyarrow

The following builds were skipped because they don't evaluate on x86_64-linux: python35Packages.pyarrow, python36Packages.pyarrow

Partial log (click to expand)
```
  File "/nix/store/15bvrcs2qn69h5rjl2sva046x3kwx3wy-python2.7-bootstrapped-pip-9.0.1/lib/python2.7/site-packages/pkg_resources/__init__.py", line 1158, in obtain
    return installer(requirement)
  File "/nix/store/15bvrcs2qn69h5rjl2sva046x3kwx3wy-python2.7-bootstrapped-pip-9.0.1/lib/python2.7/site-packages/setuptools/dist.py", line 528, in fetch_build_egg
    return cmd.easy_install(req)
  File "/nix/store/15bvrcs2qn69h5rjl2sva046x3kwx3wy-python2.7-bootstrapped-pip-9.0.1/lib/python2.7/site-packages/setuptools/command/easy_install.py", line 667, in easy_install
    raise DistutilsError(msg)
distutils.errors.DistutilsError
: Could not find suitable distribution for Requirement.parse('setuptools_scm')
builder for ‘/nix/store/hra30z4pivm0pm1lhn9hi85p02ifjibn-python2.7-pyarrow-0.8.0.drv’ failed with exit code 1
error: build of ‘/nix/store/hra30z4pivm0pm1lhn9hi85p02ifjibn-python2.7-pyarrow-0.8.0.drv’ failed
```

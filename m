From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diceware: init at 0.9.3
Date: Tue, 27 Feb 2018 00:38:46 +0000
Message-ID: <35569.c368703672@nixpkgs.nixlore.dev>
In-Reply-To: <35569@nixpkgs.nixlore.dev>
References: <35569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35569#issuecomment-368703672
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35569&attempt_id=e1c4bad6-539a-4f21-8cd8-9c25e77edeea)

Partial log (click to expand)
```
    return self.obtain(req, installer)
  File "/nix/store/grysm67ssvcr3irfwnbi1qhvs4929cl5-python2.7-bootstrapped-pip-9.0.1/lib/python2.7/site-packages/pkg_resources/__init__.py", line 1158, in obtain
    return installer(requirement)
  File "/nix/store/grysm67ssvcr3irfwnbi1qhvs4929cl5-python2.7-bootstrapped-pip-9.0.1/lib/python2.7/site-packages/setuptools/dist.py", line 528, in fetch_build_egg
    return cmd.easy_install(req)
  File "/nix/store/grysm67ssvcr3irfwnbi1qhvs4929cl5-python2.7-bootstrapped-pip-9.0.1/lib/python2.7/site-packages/setuptools/command/easy_install.py", line 667, in easy_install
    raise DistutilsError(msg)
distutils.errors.DistutilsError: Could not find suitable distribution for Requirement.parse('pytest_runner')
builder for '/nix/store/r9gqgsp38916vz6kr7n5lmg8z25nrznd-diceware-0.9.3.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/r9gqgsp38916vz6kr7n5lmg8z25nrznd-diceware-0.9.3.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Eduvpn client: init at 1.0.1
Date: Wed, 28 Feb 2018 15:01:34 +0000
Message-ID: <36122.c369266515@nixpkgs.nixlore.dev>
In-Reply-To: <36122@nixpkgs.nixlore.dev>
References: <36122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36122#issuecomment-369266515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36122&attempt_id=dd818299-2cd8-44f9-9b04-7967f65ee6d3)

Partial log (click to expand)
```
    return self.obtain(req, installer)
  File "/nix/store/h4gag637wxnip0wcfc4n2hngixq565sz-python2.7-bootstrapped-pip-9.0.1/lib/python2.7/site-packages/pkg_resources/__init__.py", line 1158, in obtain
    return installer(requirement)
  File "/nix/store/h4gag637wxnip0wcfc4n2hngixq565sz-python2.7-bootstrapped-pip-9.0.1/lib/python2.7/site-packages/setuptools/dist.py", line 528, in fetch_build_egg
    return cmd.easy_install(req)
  File "/nix/store/h4gag637wxnip0wcfc4n2hngixq565sz-python2.7-bootstrapped-pip-9.0.1/lib/python2.7/site-packages/setuptools/command/easy_install.py", line 667, in easy_install
    raise DistutilsError(msg)
distutils.errors.DistutilsError: Could not find suitable distribution for Requirement.parse('pytest-runner')
builder for ‘/nix/store/azi911lanamwcy1ai39j8zsgpyrrr7p6-eduvpn-client-1.0rc11.drv’ failed with exit code 1
error: build of ‘/nix/store/azi911lanamwcy1ai39j8zsgpyrrr7p6-eduvpn-client-1.0rc11.drv’ failed
```

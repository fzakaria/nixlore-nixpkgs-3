From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysrim: init at 0.5.8
Date: Wed, 08 Aug 2018 20:58:38 +0000
Message-ID: <44756.c411550161@nixpkgs.nixlore.dev>
In-Reply-To: <44756@nixpkgs.nixlore.dev>
References: <44756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44756#issuecomment-411550161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44756&attempt_id=71483237-f55b-491c-96bd-357069d4172b)

Attempted: python2.pkgs.pysrim, python3.pkgs.pysrim

Partial log (click to expand)
```
    return self.obtain(req, installer)
  File "/nix/store/vb2s9qiv4l9gr2q152sn6kfy30gx10kx-python3.6-bootstrapped-pip-18.0/lib/python3.6/site-packages/pkg_resources/__init__.py", line 1068, in obtain
    return installer(requirement)
  File "/nix/store/vb2s9qiv4l9gr2q152sn6kfy30gx10kx-python3.6-bootstrapped-pip-18.0/lib/python3.6/site-packages/setuptools/dist.py", line 581, in fetch_build_egg
    return cmd.easy_install(req)
  File "/nix/store/vb2s9qiv4l9gr2q152sn6kfy30gx10kx-python3.6-bootstrapped-pip-18.0/lib/python3.6/site-packages/setuptools/command/easy_install.py", line 670, in easy_install
    raise DistutilsError(msg)
distutils.errors.DistutilsError: Could not find suitable distribution for Requirement.parse('pytest-runner')
builder for '/nix/store/jirxxs8w5df0c5239zlxzpns5jw5g0dr-python3.6-pysrim-0.5.8.drv' failed with exit code 1
error: build of '/nix/store/g8dxa982laklbaw7rxi62paqizhhnril-python2.7-pysrim-0.5.8.drv', '/nix/store/jirxxs8w5df0c5239zlxzpns5jw5g0dr-python3.6-pysrim-0.5.8.drv' failed
```

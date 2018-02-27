From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diceware: init at 0.9.3
Date: Tue, 27 Feb 2018 01:04:25 +0000
Message-ID: <35569.c368709101@nixpkgs.nixlore.dev>
In-Reply-To: <35569@nixpkgs.nixlore.dev>
References: <35569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35569#issuecomment-368709101
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35569&attempt_id=94a077eb-2be5-44b3-b81c-5e9497f0b3c5)

Partial log (click to expand)
```
    return self.obtain(req, installer)
  File "/nix/store/h4gag637wxnip0wcfc4n2hngixq565sz-python2.7-bootstrapped-pip-9.0.1/lib/python2.7/site-packages/pkg_resources/__init__.py", line 1158, in obtain
    return installer(requirement)
  File "/nix/store/h4gag637wxnip0wcfc4n2hngixq565sz-python2.7-bootstrapped-pip-9.0.1/lib/python2.7/site-packages/setuptools/dist.py", line 528, in fetch_build_egg
    return cmd.easy_install(req)
  File "/nix/store/h4gag637wxnip0wcfc4n2hngixq565sz-python2.7-bootstrapped-pip-9.0.1/lib/python2.7/site-packages/setuptools/command/easy_install.py", line 667, in easy_install
    raise DistutilsError(msg)
distutils.errors.DistutilsError: Could not find suitable distribution for Requirement.parse('pytest_runner')
builder for ‘/nix/store/jmq5nyayd6wh7azmjs3bxbrg0wr13x1j-diceware-0.9.3.drv’ failed with exit code 1
error: build of ‘/nix/store/jmq5nyayd6wh7azmjs3bxbrg0wr13x1j-diceware-0.9.3.drv’ failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: grpcio: 1.9.1 -> 1.12.0
Date: Fri, 01 Jun 2018 10:30:39 +0000
Message-ID: <41300.c393841163@nixpkgs.nixlore.dev>
In-Reply-To: <41300@nixpkgs.nixlore.dev>
References: <41300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41300#issuecomment-393841163
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41300&attempt_id=1404263a-1fcb-454f-9b36-06d4c1769cbe)

Attempted: python27Packages.grpcio, python36Packages.grpcio

Partial log (click to expand)
```
  File "/nix/store/30my13v47snx921qsfaxrlbmqn7hcakr-python3.6-bootstrapped-pip-10.0.1/lib/python3.6/site-packages/setuptools/command/build_ext.py", line 78, in run
    _build_ext.run(self)
  File "/nix/store/vidjaj14dsiglsvghxrab1y74kad8d3l-python3-3.6.5/lib/python3.6/distutils/command/build_ext.py", line 339, in run
    self.build_extensions()
  File "/private/tmp/nix-build-python3.6-grpcio-1.12.0.drv-0/grpcio-1.12.0/src/python/grpcio/commands.py", line 278, in build_extensions
    raise Exception("make command failed!")
Exception: make command failed!
builder for '/nix/store/nirlrmdlhcqa68vhd170h4pcxlz1csqr-python2.7-grpcio-1.12.0.drv' failed with exit code 1
builder for '/nix/store/xvl1niqlx1al7f84a7jg68bahpnbylr5-python3.6-grpcio-1.12.0.drv' failed with exit code 1
error: build of '/nix/store/nirlrmdlhcqa68vhd170h4pcxlz1csqr-python2.7-grpcio-1.12.0.drv', '/nix/store/xvl1niqlx1al7f84a7jg68bahpnbylr5-python3.6-grpcio-1.12.0.drv' failed
```

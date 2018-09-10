From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.{pydub,readme_renderer,pyfakefs,us,restview}: fix build
Date: Mon, 10 Sep 2018 20:45:49 +0000
Message-ID: <46488.c420054789@nixpkgs.nixlore.dev>
In-Reply-To: <46488@nixpkgs.nixlore.dev>
References: <46488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46488#issuecomment-420054789
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46488&attempt_id=36f7b138-ff13-48ef-9ac7-2f7996f35fab)

Attempted: python27Packages.pyfakefs, python36Packages.pyfakefs

Partial log (click to expand)
```
OK (skipped=231, expected failures=1)
============================= test session starts ==============================
platform darwin -- Python 3.6.6, pytest-3.7.4, py-1.5.4, pluggy-0.7.1
rootdir: /private/tmp/nix-build-python3.6-pyfakefs-3.4.3.drv-0/source, inifile:
plugins: pyfakefs-3.4.3
collected 1 item

pyfakefs/tests/pytest_plugin_test.py .                                   [100%]

=========================== 1 passed in 0.06 seconds ===========================
```

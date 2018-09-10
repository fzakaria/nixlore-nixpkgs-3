From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.{pydub,readme_renderer,pyfakefs,us,restview}: fix build
Date: Mon, 10 Sep 2018 20:23:06 +0000
Message-ID: <46488.c420047649@nixpkgs.nixlore.dev>
In-Reply-To: <46488@nixpkgs.nixlore.dev>
References: <46488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46488#issuecomment-420047649
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46488&attempt_id=94368343-9c40-408b-ac27-c0cf6a68522b)

Attempted: python27Packages.pyfakefs, python36Packages.pyfakefs

Partial log (click to expand)
```
OK (skipped=278, expected failures=1)
============================= test session starts ==============================
platform linux -- Python 3.6.6, pytest-3.7.4, py-1.5.4, pluggy-0.7.1
rootdir: /build/source, inifile:
plugins: pyfakefs-3.4.3
collected 1 item

pyfakefs/tests/pytest_plugin_test.py .                                   [100%]

=========================== 1 passed in 0.04 seconds ===========================
```

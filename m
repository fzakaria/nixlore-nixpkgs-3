From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pelican: 3.7.1 -> 4.0.0
Date: Mon, 19 Nov 2018 04:43:01 +0000
Message-ID: <50669.c439770088@nixpkgs.nixlore.dev>
In-Reply-To: <50669@nixpkgs.nixlore.dev>
References: <50669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50669#issuecomment-439770088
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50669&attempt_id=1fb12412-a769-4418-85df-7ea251493f9a)

Attempted: python36Packages.pelican

Partial log (click to expand)
```
  import imp  # Avoid import loop in Python 3
WARNING: /nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/lib/python3.6/importlib/_bootstrap.py:219: ImportWarning: can't resolve package from __spec__ or __package__, falling back on __name__ and __path__
  |   return f(*args, **kwds)
  |
.................................................................................................................ss........ssssssssssssssss............................................................................................................
----------------------------------------------------------------------
Ran 247 tests in 11.527s

OK (skipped=18)
/nix/store/1w5jyzh7xjixixdlbbd8swn8x4r7488q-python3.6-pelican-4.0.0
```

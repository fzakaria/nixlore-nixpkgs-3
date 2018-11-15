From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update jupyter packages to python 3 only packages with 27 support
Date: Thu, 15 Nov 2018 19:25:01 +0000
Message-ID: <49721.c439160090@nixpkgs.nixlore.dev>
In-Reply-To: <49721@nixpkgs.nixlore.dev>
References: <49721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49721#issuecomment-439160090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49721&attempt_id=2fba7244-e3cd-42d5-8aaf-6ec94dcda186)

Attempted: python27Packages.jupyter, python27Packages.jupyter_console

Partial log (click to expand)
```
cannot build derivation '/nix/store/m8gk440hdgm9imkl5gr6xb3ray0d2rgf-python2.7-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rrg84r1643ikylqhryv5dxb86ynrdifx-python2.7-qtconsole-4.4.2.drv': 1 dependencies couldn't be built
........................................
----------------------------------------------------------------------
Ran 40 tests in 0.114s

OK
pytestcachePhase
cannot build derivation '/nix/store/lqqgzzgnqyqrkng4ibi27sfbv6d4sp13-python2.7-jupyter-1.0.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/98sqchc2rbhvwxgiqncc1y2dskwwh92s-python2.7-jupyter_console-5.2.0.drv', '/nix/store/lqqgzzgnqyqrkng4ibi27sfbv6d4sp13-python2.7-jupyter-1.0.0.drv' failed
```

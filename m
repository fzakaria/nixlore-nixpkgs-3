From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update jupyter packages to python 3 only packages with 27 support
Date: Thu, 15 Nov 2018 19:23:14 +0000
Message-ID: <49721.c439159537@nixpkgs.nixlore.dev>
In-Reply-To: <49721@nixpkgs.nixlore.dev>
References: <49721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49721#issuecomment-439159537
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49721&attempt_id=5e4854c6-30c0-41d0-9cce-fdfbf5142ac7)

Attempted: python27Packages.jupyter, python27Packages.jupyter_console

Partial log (click to expand)
```
checking for references to /build in /nix/store/2rvm35cnywsawfr49szvb71x473cvvsv-python2.7-ipywidgets-7.4.2...
running install tests
........................................
----------------------------------------------------------------------
Ran 40 tests in 0.112s

OK
pytestcachePhase
cannot build derivation '/nix/store/cpdhrch8r19l4cnan1jp44zsw9blqbss-python2.7-jupyter-1.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/azp24d0jlj267k24mvwr4sy407016rxk-python2.7-jupyter_console-5.2.0.drv', '/nix/store/cpdhrch8r19l4cnan1jp44zsw9blqbss-python2.7-jupyter-1.0.0.drv' failed
```

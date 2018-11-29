From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-mnist: init at 0.6
Date: Thu, 29 Nov 2018 13:41:46 +0000
Message-ID: <50655.c442837404@nixpkgs.nixlore.dev>
In-Reply-To: <50655@nixpkgs.nixlore.dev>
References: <50655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50655#issuecomment-442837404
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50655&attempt_id=d0c2132c-e6f3-4cb4-bc46-a9acf7df7878)

Attempted: python2Packages.python-mnist, python3Packages.python-mnist

Partial log (click to expand)
```
reading manifest template 'MANIFEST.in'
writing manifest file 'python_mnist.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/h4dxzrz8r9h7blmpnsr1mw8vwi2c27xc-python2.7-python-mnist-0.6
/nix/store/3bngxlhks8hr42i7ah6c53vgfvrhivs9-python3.7-python-mnist-0.6
```

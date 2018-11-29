From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-mnist: init at 0.6
Date: Thu, 29 Nov 2018 13:42:20 +0000
Message-ID: <50655.c442837576@nixpkgs.nixlore.dev>
In-Reply-To: <50655@nixpkgs.nixlore.dev>
References: <50655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50655#issuecomment-442837576
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50655&attempt_id=f1919e28-c4d4-41ba-bad0-8ce48e1c4e0b)

Attempted: python2Packages.python-mnist, python3Packages.python-mnist

Partial log (click to expand)
```
reading manifest template 'MANIFEST.in'
writing manifest file 'python_mnist.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/r5kvf1k3z65zrj720206bq1n6j6km8sn-python2.7-python-mnist-0.6
/nix/store/0bhahxmsbgc47n8y8vfq16qqlx3vn1kn-python3.7-python-mnist-0.6
```

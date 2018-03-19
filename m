From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openblas, numpy: fix w/musl
Date: Mon, 19 Mar 2018 16:32:37 +0000
Message-ID: <37047.c374276462@nixpkgs.nixlore.dev>
In-Reply-To: <37047@nixpkgs.nixlore.dev>
References: <37047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37047#issuecomment-374276462
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37047&attempt_id=d03713c6-bc6b-4917-b6c2-83d004e49dbe)

Attempted: python2Packages.numpy, python3Packages.numpy

Partial log (click to expand)
```
cannot build derivation '/nix/store/m4s49l2nbpabzrkzv7iflr30xgi75ai5-python3.6-bootstrapped-pip-9.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/in78afyj2j1vcrnwbv551xh16fkw7p8w-python2.7-setuptools-38.4.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qjq6ldffgp9mjrw84ilig1br9pfz3yvk-python3.6-setuptools-38.4.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/sj2cny5nvadkyxxn6xhfzqfh5xbvmrbx-python2.7-coverage-4.5.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/p2blb1b77x62dbk679wmclif18cps2yj-python3.6-coverage-4.5.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/792c8sl808wqig3m499xirn0r73593sk-python2.7-nose-1.3.7.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/bpqzz1mbk5rgc9lf8nh94h4kdmvv3w19-python3.6-nose-1.3.7.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/gym169kwm33ixdkfxcr455jfsr7r2rlk-python2.7-numpy-1.14.2.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/4ycfn4xab7zr4sxd61nfy3k78w4hnbli-python3.6-numpy-1.14.2.drv': 7 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4ycfn4xab7zr4sxd61nfy3k78w4hnbli-python3.6-numpy-1.14.2.drv', '/nix/store/gym169kwm33ixdkfxcr455jfsr7r2rlk-python2.7-numpy-1.14.2.drv' failed
```

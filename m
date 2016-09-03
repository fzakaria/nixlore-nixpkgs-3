From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 16.09
Date: Sat, 03 Sep 2016 10:45:26 +0000
Message-ID: <18209.c244539718@nixpkgs.nixlore.dev>
In-Reply-To: <18209@nixpkgs.nixlore.dev>
References: <18209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18209#issuecomment-244539718
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been to build `pypy` just fine locally from the release-16.09 branch, can someone try to relaunch the hydra build?

```
$ nix-build -A pypy
/nix/store/kakm6a50q46907w32ij4z3bda303mnh3-pypy-5.3.1
$ /nix/store/kakm6a50q46907w32ij4z3bda303mnh3-pypy-5.3.1/bin/pypy --version
Python 2.7.10 (7e8df3df96417c16c2d55b41352ec82c9c69c978, Sep 03 2016, 07:01:29)
[PyPy 5.3.1 with GCC 5.4.0]
```

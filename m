From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycaption: fix build
Date: Sat, 08 Sep 2018 09:16:07 +0000
Message-ID: <46356.c419626013@nixpkgs.nixlore.dev>
In-Reply-To: <46356@nixpkgs.nixlore.dev>
References: <46356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46356#issuecomment-419626013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46356&attempt_id=36de6067-5c83-48a0-9bfe-75001dca0878)

Attempted: python36Packages.pycaption

The following builds were skipped because they don't evaluate on x86_64-darwin: gnomecaption

Partial log (click to expand)
```
Requirement already satisfied: six>=1.9.0 in /nix/store/lzq4ax4glj09dvnipwslav7fxvggcq4s-python3.6-six-1.11.0/lib/python3.6/site-packages (from pycaption==1.0.1) (1.11.0)
Requirement already satisfied: cssutils>=0.9.10 in /nix/store/vnwzhcpmra1m8bv4cr5f79lvr4n2jz7x-python3.6-cssutils-1.0.2/lib/python3.6/site-packages (from pycaption==1.0.1) (1.0.2)
Installing collected packages: pycaption
Successfully installed pycaption-1.0.1
/private/tmp/nix-build-python3.6-pycaption-1.0.1.drv-0/pycaption-1.0.1
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ma0xsk3iqaj3mqvw9dj1i2pakykb95ri-python3.6-pycaption-1.0.1/lib
patching script interpreter paths in /nix/store/ma0xsk3iqaj3mqvw9dj1i2pakykb95ri-python3.6-pycaption-1.0.1
/nix/store/ma0xsk3iqaj3mqvw9dj1i2pakykb95ri-python3.6-pycaption-1.0.1
```

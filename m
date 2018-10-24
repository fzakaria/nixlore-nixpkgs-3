From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.qtpy: 1.4.2 -> 1.5.2
Date: Wed, 24 Oct 2018 05:28:52 +0000
Message-ID: <48947.c432517839@nixpkgs.nixlore.dev>
In-Reply-To: <48947@nixpkgs.nixlore.dev>
References: <48947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48947#issuecomment-432517839
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48947&attempt_id=106c39b2-1729-4b99-b9e9-6adafaddb577)

Attempted: python36Packages.qtpy

Partial log (click to expand)
```
/private/tmp/nix-build-python3.6-QtPy-1.5.2.drv-0/QtPy-1.5.2/dist /private/tmp/nix-build-python3.6-QtPy-1.5.2.drv-0/QtPy-1.5.2
Processing ./QtPy-1.5.2-py2.py3-none-any.whl
Installing collected packages: QtPy
Successfully installed QtPy-1.5.2
/private/tmp/nix-build-python3.6-QtPy-1.5.2.drv-0/QtPy-1.5.2
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/m63grqd3ihapndg8v8l0r9s4z6bf6imk-python3.6-QtPy-1.5.2/lib
patching script interpreter paths in /nix/store/m63grqd3ihapndg8v8l0r9s4z6bf6imk-python3.6-QtPy-1.5.2
/nix/store/m63grqd3ihapndg8v8l0r9s4z6bf6imk-python3.6-QtPy-1.5.2
```

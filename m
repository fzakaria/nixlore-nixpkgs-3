From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] electrum and electron-cash: add support for btchip library
Date: Thu, 27 Sep 2018 17:37:54 +0000
Message-ID: <40816.c425179566@nixpkgs.nixlore.dev>
In-Reply-To: <40816@nixpkgs.nixlore.dev>
References: <40816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40816#issuecomment-425179566
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40816&attempt_id=8c56ef94-7cb9-4b34-8e43-192422220989)

Attempted: pythonPackages.btchip

Partial log (click to expand)
```
Installing collected packages: btchip-python
Successfully installed btchip-python-0.1.28
/build/btchip-python-0.1.28
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/779g4663zykwj7ifbrmiycp0bqw3izwa-python2.7-btchip-python-0.1.28
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/779g4663zykwj7ifbrmiycp0bqw3izwa-python2.7-btchip-python-0.1.28/lib
patching script interpreter paths in /nix/store/779g4663zykwj7ifbrmiycp0bqw3izwa-python2.7-btchip-python-0.1.28
checking for references to /build in /nix/store/779g4663zykwj7ifbrmiycp0bqw3izwa-python2.7-btchip-python-0.1.28...
/nix/store/779g4663zykwj7ifbrmiycp0bqw3izwa-python2.7-btchip-python-0.1.28
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] electrum and electron-cash: add support for btchip library
Date: Thu, 27 Sep 2018 17:37:47 +0000
Message-ID: <40816.c425179518@nixpkgs.nixlore.dev>
In-Reply-To: <40816@nixpkgs.nixlore.dev>
References: <40816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40816#issuecomment-425179518
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40816&attempt_id=e1ca417e-6547-4154-8a09-2937346f11df)

Attempted: pythonPackages.btchip

Partial log (click to expand)
```
Installing collected packages: btchip-python
Successfully installed btchip-python-0.1.28
/build/btchip-python-0.1.28
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2ywmhw6xgmfgkvfnlf6pw75dmw1m3d98-python2.7-btchip-python-0.1.28
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2ywmhw6xgmfgkvfnlf6pw75dmw1m3d98-python2.7-btchip-python-0.1.28/lib
patching script interpreter paths in /nix/store/2ywmhw6xgmfgkvfnlf6pw75dmw1m3d98-python2.7-btchip-python-0.1.28
checking for references to /build in /nix/store/2ywmhw6xgmfgkvfnlf6pw75dmw1m3d98-python2.7-btchip-python-0.1.28...
/nix/store/2ywmhw6xgmfgkvfnlf6pw75dmw1m3d98-python2.7-btchip-python-0.1.28
```

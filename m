From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.dask-*: init
Date: Tue, 18 Sep 2018 17:17:32 +0000
Message-ID: <46627.c422476009@nixpkgs.nixlore.dev>
In-Reply-To: <46627@nixpkgs.nixlore.dev>
References: <46627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46627#issuecomment-422476009
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46627&attempt_id=4d5489ce-296c-403b-a3d2-8b7be1c20602)

Attempted: pythonPackages.dask-xgboost, pythonPackages.dask-image, pythonPackages.slicerator, pythonPackages.pims, pythonPackages.dask-jobqueue, pythonPackages.dask-glm, pythonPackages.dask-ml

Partial log (click to expand)
```
Requirement already satisfied: pyparsing>=2.0.2 in /nix/store/56w12zli8nzyfzym98nrdcqxh55vsi5i-python2.7-pyparsing-2.2.0/lib/python2.7/site-packages (from packaging->dask-ml==0.10.0) (2.2.0)
Requirement already satisfied: cloudpickle>=0.2.2 in /nix/store/xyqy01gg5nvnnzr2fgcvxx46q5yc3jd1-python2.7-cloudpickle-0.5.5/lib/python2.7/site-packages (from dask-glm->dask-ml==0.10.0) (0.5.5)
Installing collected packages: dask-ml
Successfully installed dask-ml-0.10.0
/private/tmp/nix-build-python2.7-dask-ml-0.10.0.drv-0/dask-ml-0.10.0
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1ffmsz0xscavamaz9a91fcclwf1q8c33-python2.7-dask-ml-0.10.0/lib
patching script interpreter paths in /nix/store/1ffmsz0xscavamaz9a91fcclwf1q8c33-python2.7-dask-ml-0.10.0
error: build of '/nix/store/qwkmb5gmr8x0zbnaggm9c52lbsq8315q-python2.7-dask-xgboost-0.1.5.drv' failed
```

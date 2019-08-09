From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.dask: 1.2.2 -> 2.2.0
Date: Fri, 09 Aug 2019 02:02:17 +0000
Message-ID: <66348.r272915711@nixpkgs.nixlore.dev>
In-Reply-To: <66348@nixpkgs.nixlore.dev>
References: <66348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66348#pullrequestreview-272915711
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

quite a few breakages, not all of them your fault
```
[17 built (7 failed), 18 copied (559.4 MiB), 70.8 MiB DL]
error: build of '/nix/store/hq2i8rff4kjnk5ix5ijv7z8hnzd631wq-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/66348
1 package are marked as broken and were skipped:
python37Packages.imgaug

11 package failed to build:
python37Packages.aplpy python37Packages.blaze python37Packages.dask-glm python37Packages.dask-ml python37Packages.dask-xgboost python37Packages.datashader python37Packages.intake python37Packages.odo python37Packages.starfish python37Packages.streamz python37Packages.sunpy

15 package were build:
python37Packages.caffe python37Packages.dask python37Packages.dask-image python37Packages.dask-jobqueue python37Packages.dask-mpi python37Packages.distributed python37Packages.fsspec python37Packages.glymur python37Packages.image-match python37Packages.pims python37Packages.pyfftw python37Packages.rl-coach python37Packages.scikitimage python37Packages.slicedimage python37Packages.stumpy
```

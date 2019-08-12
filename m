From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] intake: 0.4.4 -> 0.5.3
Date: Mon, 12 Aug 2019 19:40:58 +0000
Message-ID: <66412.r273907648@nixpkgs.nixlore.dev>
In-Reply-To: <66412@nixpkgs.nixlore.dev>
References: <66412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66412#pullrequestreview-273907648
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still getting a fair number of failures

```
[39 built (6 failed), 253 copied (1574.9 MiB), 454.1 MiB DL]
error: build of '/nix/store/lxika718nsqqrv07gg6bfh2aj3j400jb-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/66412
1 package are marked as broken and were skipped:
python37Packages.imgaug

11 package failed to build:
python37Packages.aplpy python37Packages.blaze python37Packages.dask-glm python37Packages.dask-ml python37Packages.dask-xgboost python37Packages.datashader python37Packages.odo python37Packages.optuna python37Packages.starfish python37Packages.streamz python37Packages.sunpy

33 package were build:
python27Packages.bokeh python27Packages.colorcet python27Packages.holoviews python27Packages.hvplot python27Packages.panel python27Packages.param python27Packages.pyct python27Packages.pyviz-comms python27Packages.runway-python python37Packages.bokeh python37Packages.caffe python37Packages.colorcet python37Packages.dask python37Packages.dask-image python37Packages.dask-jobqueue python37Packages.dask-mpi python37Packages.distributed python37Packages.glymur python37Packages.holoviews python37Packages.hvplot python37Packages.image-match python37Packages.intake python37Packages.panel python37Packages.param python37Packages.pims python37Packages.pyct python37Packages.pyfftw python37Packages.pyviz-comms python37Packages.rl-coach python37Packages.runway-python python37Packages.scikitimage python37Packages.slicedimage python37Packages.stumpy
```

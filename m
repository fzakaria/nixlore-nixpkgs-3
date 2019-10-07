From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pandas: 0.25.0 -> 0.25.1
Date: Mon, 07 Oct 2019 07:22:18 +0000
Message-ID: <70473.r297938601@nixpkgs.nixlore.dev>
In-Reply-To: <70473@nixpkgs.nixlore.dev>
References: <70473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70473#pullrequestreview-297938601
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (7 broken on master)
diff LGTM

```
[63 built (6 failed)]
error: build of '/nix/store/s6mrcz2gdf0n7jdi2cimk87ysmnjdcf4-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/70473
1 package are marked as broken and were skipped:
python37Packages.imgaug

7 package failed to build:
python37Packages.acoustics python37Packages.blaze python37Packages.cufflinks python37Packages.datashader python37Packages.ibis-framework python37Packages.odo python37Packages.sunpy

66 package were build:
csvs-to-sqlite python37Packages.Quandl python37Packages.altair python37Packages.aplpy python37Packages.atomman python37Packages.awkward python37Packages.bkcharts python37Packages.caffe python37Packages.cnvkit python37Packages.dask python37Packages.dask-glm python37Packages.dask-image python37Packages.dask-jobqueue python37Packages.dask-ml python37Packages.dask-mpi python37Packages.dask-xgboost python37Packages.dftfit python37Packages.distributed python37Packages.drms python37Packages.fastparquet python37Packages.geopandas python37Packages.glymur python37Packages.google_cloud_bigquery python37Packages.google_cloud_monitoring python37Packages.histbook python37Packages.holoviews python37Packages.hvplot python37Packages.image-match python37Packages.imbalanced-learn python37Packages.intake python37Packages.lammps-cython python37Packages.nipype python37Packages.optuna python37Packages.osmnx python37Packages.pandas python37Packages.partd python37Packages.pims python37Packages.pvlib python37Packages.pyarrow python37Packages.pybids python37Packages.pyfftw python37Packages.pymatgen python37Packages.pymatgen-lammps python37Packages.pymc3 python37Packages.pytrends python37Packages.rl-coach python37Packages.scikit-bio python37Packages.scikitimage python37Packages.seaborn python37Packages.slicedimage python37Packages.starfish python37Packages.statsmodels python37Packages.streamz python37Packages.stumpy python37Packages.sumo python37Packages.tablib python37Packages.trackpy python37Packages.uproot python37Packages.uproot-methods python37Packages.vega python37Packages.vega_datasets python37Packages.vidstab python37Packages.wrf-python python37Packages.xarray python37Packages.xgboost visidata
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>

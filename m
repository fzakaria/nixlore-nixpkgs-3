From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix missing pypi package for tables
Date: Thu, 07 Nov 2019 00:10:27 +0000
Message-ID: <72930.r312899285@nixpkgs.nixlore.dev>
In-Reply-To: <72930@nixpkgs.nixlore.dev>
References: <72930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72930#pullrequestreview-312899285
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nix-review (x86_64-linux, NixOS with sandboxing)
```
1 package are marked as broken and were skipped:
python37Packages.imgaug

23 package failed to build:
python37Packages.atomman python37Packages.blaze python37Packages.dask-ml python37Packages.dftfit python37Packages.google_cloud_bigquery python37Packages.hvplot python37Packages.ibis-framework python37Packages.imbalanced-learn python37Packages.intake python37Packages.lammps-cython python37Packages.mesa python37Packages.nipype python37Packages.odo python37Packages.optuna python37Packages.pymatgen python37Packages.pymatgen-lammps python37Packages.rl-coach python37Packages.slicedimage python37Packages.starfish python37Packages.streamz python37Packages.sumo python37Packages.sunpy python37Packages.vega

56 package were build:
csvs-to-sqlite paperwork python37Packages.Quandl python37Packages.acoustics python37Packages.altair python37Packages.aplpy python37Packages.awkward python37Packages.bkcharts python37Packages.caffe python37Packages.cnvkit python37Packages.cufflinks python37Packages.dask python37Packages.dask-glm python37Packages.dask-image python37Packages.dask-jobqueue python37Packages.dask-mpi python37Packages.dask-xgboost python37Packages.datashader python37Packages.distributed python37Packages.drms python37Packages.fastparquet python37Packages.geopandas python37Packages.glymur python37Packages.google_cloud_monitoring python37Packages.histbook python37Packages.holoviews python37Packages.image-match python37Packages.osmnx python37Packages.pandas python37Packages.partd python37Packages.phik python37Packages.pims python37Packages.pvlib python37Packages.pyarrow python37Packages.pybids python37Packages.pyfftw python37Packages.pymc3 python37Packages.pytrends python37Packages.scikit-bio python37Packages.scikitimage python37Packages.seaborn python37Packages.statsmodels python37Packages.stumpy python37Packages.tables python37Packages.tablib python37Packages.trackpy python37Packages.uproot python37Packages.uproot-methods python37Packages.vega_datasets python37Packages.vidstab python37Packages.wrf-python python37Packages.xarray python37Packages.xgboost python38Packages.tables streamlit visidata
```
None of the failures appear to be due to this bump.

Reviewed-by: veprbl <veprbl@users.noreply.github.com>

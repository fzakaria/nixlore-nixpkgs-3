From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.msgpack: 0.6.2 -> 1.0.0
Date: Wed, 26 Feb 2020 19:56:24 +0000
Message-ID: <80855.r365198223@nixpkgs.nixlore.dev>
In-Reply-To: <80855@nixpkgs.nixlore.dev>
References: <80855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80855#pullrequestreview-365198223
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM

failures are broken on master
```
https://github.com/NixOS/nixpkgs/pull/80855
31 package failed to build:
python27Packages.locustio python27Packages.numcodecs python27Packages.zarr python37Packages.dask-jobqueue python37Packages.datashader python37Packages.dftfit python37Packages.intake python37Packages.lammps-cython python37Packages.locustio python37Packages.monty python37Packages.numcodecs python37Packages.pymatgen python37Packages.pymatgen-lammps python37Packages.streamz python37Packages.stumpy python37Packages.sumo python37Packages.wordfreq python37Packages.zarr python38Packages.dask-jobqueue python38Packages.datashader python38Packages.dftfit python38Packages.intake python38Packages.lammps-cython python38Packages.monty python38Packages.numcodecs python38Packages.pymatgen python38Packages.pymatgen-lammps python38Packages.streamz python38Packages.sumo python38Packages.wordfreq python38Packages.zarr

86 package built:
calibre gnvim maestral maestral-gui matrix-synapse neovim-qt neovim-remote pybitmessage python27Packages.Pyro4 python27Packages.cachecontrol python27Packages.cachy python27Packages.celery python27Packages.flower python27Packages.fluent-logger python27Packages.kombu python27Packages.mapbox python27Packages.msgpack python27Packages.msgpack-numpy python27Packages.poetry python27Packages.pynvim python27Packages.thinc python27Packages.zerorpc python37Packages.Pyro4 python37Packages.cachecontrol python37Packages.cachy python37Packages.celery python37Packages.channels-redis python37Packages.dask-ml python37Packages.dask-mpi python37Packages.dask-xgboost python37Packages.distributed python37Packages.django-raster python37Packages.django_redis python37Packages.djmail python37Packages.flower python37Packages.fluent-logger python37Packages.kombu python37Packages.mapbox python37Packages.msgpack python37Packages.msgpack-numpy python37Packages.poetry python37Packages.pynvim python37Packages.scikit-bio python37Packages.sentry-sdk python37Packages.spacy python37Packages.textacy python37Packages.thinc python37Packages.zerorpc python38Packages.Pyro4 python38Packages.cachecontrol python38Packages.cachy python38Packages.celery python38Packages.channels-redis python38Packages.dask-ml python38Packages.dask-mpi python38Packages.dask-xgboost python38Packages.distributed python38Packages.django-raster python38Packages.django_redis python38Packages.djmail python38Packages.flower python38Packages.fluent-logger python38Packages.kombu python38Packages.mapbox python38Packages.msgpack python38Packages.msgpack-numpy python38Packages.poetry python38Packages.pynvim python38Packages.scikit-bio python38Packages.spacy python38Packages.textacy python38Packages.thinc python38Packages.zerorpc salt sourcehut.buildsrht sourcehut.dispatchsrht sourcehut.gitsrht sourcehut.hgsrht sourcehut.listssrht sourcehut.mansrht sourcehut.metasrht sourcehut.pastesrht sourcehut.todosrht tebreak vimPlugins.sved zeronet
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>

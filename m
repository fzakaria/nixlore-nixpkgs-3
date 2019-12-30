From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.fsspec: 0.5.2 -> 0.6.2 enable tests
Date: Mon, 30 Dec 2019 14:01:28 +0000
Message-ID: <76664.c569686489@nixpkgs.nixlore.dev>
In-Reply-To: <76664@nixpkgs.nixlore.dev>
References: <76664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76664#issuecomment-569686489
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix review passes. `rl-coach` was broken before this PR and it looks non trivial to fix

Result of `nix-review pr 76664` [1](https://github.com/Mic92/nix-review)

  1 package failed to build:
- python37Packages.rl-coach

  31 package were built:
- python27Packages.diskcache
  - python37Packages.aplpy
  - python37Packages.caffe
  - python37Packages.dask
  - python37Packages.dask-glm
  - python37Packages.dask-image
  - python37Packages.dask-jobqueue
  - python37Packages.dask-ml
  - python37Packages.dask-mpi
  - python37Packages.dask-xgboost
  - python37Packages.datashader
  - python37Packages.diskcache
  - python37Packages.distributed
  - python37Packages.fsspec
  - python37Packages.glymur
  - python37Packages.image-match
  - python37Packages.imagecodecs-lite
  - python37Packages.intake
  - python37Packages.pims
  - python37Packages.pyfftw
  - python37Packages.scikitimage
  - python37Packages.slicedimage
  - python37Packages.streamz
  - python37Packages.stumpy
  - python37Packages.stytra
  - python37Packages.sunpy
  - python37Packages.tifffile
  - python38Packages.diskcache
  - python38Packages.fsspec
  - python38Packages.imagecodecs-lite
  - python38Packages.tifffile

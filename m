From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 26.0 -> 26.1
Date: Sat, 07 Dec 2019 09:42:43 +0000
Message-ID: <75122.c562834305@nixpkgs.nixlore.dev>
In-Reply-To: <75122@nixpkgs.nixlore.dev>
References: <75122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75122#issuecomment-562834305
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nix-review pr 75122` [1](https://github.com/Mic92/nix-review)

  17 package failed to build:
- cntk (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - ethminer (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python27Packages.cntk (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python37Packages.baselines (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python37Packages.dm-sonnet (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python37Packages.graph_nets (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python37Packages.optuna (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python37Packages.rl-coach (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python37Packages.streamz (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python38Packages.baselines (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python38Packages.dm-sonnet (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python38Packages.edward (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python38Packages.graph_nets (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python38Packages.tensorflow (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python38Packages.tensorflow-probability (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python38Packages.tensorflowWithCuda (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python38Packages.tflearn (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)

  53 package were build:
- ceph (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - ceph-client (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - dl-poly-classic-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - ethash (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - freecad (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - getdp (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - globalarrays (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - gromacsDoubleMpi (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - gromacsMpi (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - hdf5-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - hpl (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - rdma-core (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - ior (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - lammps-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - libceph (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - migrate (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - migrate (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - netcdf-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - neuron-full (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - neuron-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - openmolcas (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - openmpi (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - opensm (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - parmetis (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python27Packages.fipy (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python27Packages.h5py-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python27Packages.mpi4py (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python37Packages.dask-jobqueue (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python37Packages.dask-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python37Packages.dask-xgboost (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python37Packages.datashader (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python37Packages.dftfit (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python37Packages.distributed (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python37Packages.edward (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python37Packages.fipy (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python37Packages.h5py-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python37Packages.lammps-cython (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python37Packages.mpi4py (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python37Packages.neuron-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python37Packages.stumpy (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python37Packages.tensorflow (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python37Packages.tensorflow-probability (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python37Packages.tensorflowWithCuda (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python37Packages.tflearn (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python38Packages.fipy (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python38Packages.h5py-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python38Packages.mpi4py (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - python38Packages.neuron-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - quantum-espresso-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - raxml-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - samba4Full (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - scalapack (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - scotch (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)
  - siesta-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflowWithoutCuda ,infiniband-diags)

build failures seems to be unrelated.

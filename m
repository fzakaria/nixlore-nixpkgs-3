From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 26.1 -> 27.0
Date: Wed, 25 Dec 2019 21:46:45 +0000
Message-ID: <76413.c568933654@nixpkgs.nixlore.dev>
In-Reply-To: <76413@nixpkgs.nixlore.dev>
References: <76413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76413#issuecomment-568933654
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nix-review pr 76413` [1](https://github.com/Mic92/nix-review)

  14 package are marked as broken and were skipped:
- bareos (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - libtensorflow (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python27Packages.baselines (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python27Packages.dm-sonnet (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python27Packages.edward (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python27Packages.graph_nets (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python27Packages.tensorflow (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python27Packages.tensorflow-build (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python27Packages.tensorflow-probability (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python27Packages.tensorflowWithCuda (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python27Packages.tensorflowWithoutCuda (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python27Packages.tflearn (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.cntk (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python38Packages.cntk (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)

  20 package failed to build:
- ceph (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - ceph-client (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - ethminer (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - libceph (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.dask-ml (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.datashader (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.dm-sonnet (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.graph_nets (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.optuna (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.rl-coach (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.stumpy (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python38Packages.baselines (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python38Packages.dm-sonnet (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python38Packages.edward (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python38Packages.graph_nets (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python38Packages.tensorflow (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python38Packages.tensorflow-probability (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python38Packages.tensorflowWithCuda (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python38Packages.tflearn (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - sambaFull (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)

  53 package were build:
- cntk (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - dl-poly-classic-mpi (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - ethash (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - freecad (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - getdp (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - globalarrays (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - gromacsDoubleMpi (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - gromacsMpi (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - haskellPackages.haskell-mpi (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - hdf5-mpi (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - hpl (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - ior (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - lammps-mpi (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - migrate (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - netcdf-mpi (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - neuron-full (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - neuron-mpi (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - openmolcas (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - openmpi (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - opensm (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - parmetis (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python27Packages.cntk (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python27Packages.fipy (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python27Packages.h5py-mpi (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python27Packages.mpi4py (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.arviz (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.baselines (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.dask-jobqueue (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.dask-mpi (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.dask-xgboost (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.dftfit (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.distributed (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.edward (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.fipy (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.h5py-mpi (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.lammps-cython (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.mpi4py (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.neuron-mpi (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.streamz (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.tensorflow (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.tensorflow-probability (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.tensorflowWithCuda (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python37Packages.tflearn (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python38Packages.fipy (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python38Packages.h5py-mpi (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python38Packages.mpi4py (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - python38Packages.neuron-mpi (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - quantum-espresso-mpi (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - raxml-mpi (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - rdma-core (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - scalapack (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - scotch (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)
  - siesta-mpi (ceph-dev ,python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda ,samba4Full)

Build failures are propably unrelelated to this PR.

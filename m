From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update HDF5 and add option to compile Fortran2003 interface
Date: Tue, 21 Nov 2017 20:08:31 +0000
Message-ID: <31781.c346145955@nixpkgs.nixlore.dev>
In-Reply-To: <31781@nixpkgs.nixlore.dev>
References: <31781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31781#issuecomment-346145955
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last time I checked, this bump broke several packages. 

The following packages seem to build:
```
hdf5-cpp
hdf5-fortran
hdf5-mpi
netcdf
netcdf-mpi
netcdfcxx4
netcdffortran
octaveFull
python36Packages.h5py
python36Packages.h5py-mpi
python36Packages.netcdf4
python36Packages.odo
python36Packages.pandas
python36Packages.tables
```

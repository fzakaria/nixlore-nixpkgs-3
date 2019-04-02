From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5: 1.10.4 -> 1.10.5
Date: Tue, 02 Apr 2019 15:29:14 +0000
Message-ID: <58803.c479051804@nixpkgs.nixlore.dev>
In-Reply-To: <58803@nixpkgs.nixlore.dev>
References: <58803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58803#issuecomment-479051804
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build hdf5-mpi
@GrahamcOfBorg build python37Packages.h5py
@GrahamcOfBorg build python37Packages.h5py-mpi
@GrahamcOfBorg build netcdf
@GrahamcOfBorg build h5utils
@GrahamcOfBorg build gdal

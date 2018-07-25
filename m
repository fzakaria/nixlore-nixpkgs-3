From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcl: boost167 compatibility
Date: Wed, 25 Jul 2018 14:00:21 +0000
Message-ID: <43687.c407764139@nixpkgs.nixlore.dev>
In-Reply-To: <43687@nixpkgs.nixlore.dev>
References: <43687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43687#issuecomment-407764139
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43687&attempt_id=6c0995d3-5074-4b81-bc31-c6c6a26432d1)

Attempted: pcl

Partial log (click to expand)
```
[ 83%] Linking CXX executable ../bin/pcl_compute_cloud_error
[ 83%] Built target pcl_compute_cloud_error
Scanning dependencies of target pcl_gp3_surface
[ 83%] Building CXX object tools/CMakeFiles/pcl_gp3_surface.dir/gp3_surface.cpp.o
[ 83%] Linking CXX executable ../bin/pcl_gp3_surface
[ 83%] Built target pcl_gp3_surface
Scanning dependencies of target pcl_marching_cubes_reconstruction
[ 83%] Building CXX object tools/CMakeFiles/pcl_marching_cubes_reconstruction.dir/marching_cubes_reconstruction.cpp.o
building of '/nix/store/mabqppqc1bvnbvcgvicbx99h4lrpj5pq-pcl-1.8.1.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/mabqppqc1bvnbvcgvicbx99h4lrpj5pq-pcl-1.8.1.drv' failed
```

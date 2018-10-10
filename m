From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hwloc: 1.11.1 -> 2.0.2
Date: Wed, 10 Oct 2018 07:10:08 +0000
Message-ID: <48105.c428462496@nixpkgs.nixlore.dev>
In-Reply-To: <48105@nixpkgs.nixlore.dev>
References: <48105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48105#issuecomment-428462496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48105&attempt_id=bab414e7-4963-45a4-83e9-4f0c12c663ee)

Attempted: slurm, hpx

Partial log (click to expand)
```
[ 46%] Building CXX object src/components/component_storage/CMakeFiles/component_storage_component.dir/component_storage.cpp.o
[ 46%] Building CXX object src/components/component_storage/CMakeFiles/component_storage_component.dir/server/component_storage_server.cpp.o
[ 46%] Linking CXX shared library ../../../lib/libhpx_component_storage.so
[ 46%] Built target component_storage_component
Scanning dependencies of target partitioned_vector_component
[ 46%] Building CXX object src/components/containers/partitioned_vector/CMakeFiles/partitioned_vector_component.dir/partitioned_vector_component.cpp.o
[ 46%] Building CXX object src/components/containers/partitioned_vector/CMakeFiles/partitioned_vector_component.dir/partitioned_vector_component_double.cpp.o
[ 46%] Building CXX object src/components/containers/partitioned_vector/CMakeFiles/partitioned_vector_component.dir/partitioned_vector_component_int.cpp.o
building of '/nix/store/95z2ip6zglq0kdg0k4fm7zw9s1587q3m-hpx-1.1.0.drv' timed out after 3600 seconds
error: build of '/nix/store/95z2ip6zglq0kdg0k4fm7zw9s1587q3m-hpx-1.1.0.drv' failed
```

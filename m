From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpx: 1.1.0 -> 1.2.0
Date: Mon, 19 Nov 2018 17:19:58 +0000
Message-ID: <50745.c439972506@nixpkgs.nixlore.dev>
In-Reply-To: <50745@nixpkgs.nixlore.dev>
References: <50745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50745#issuecomment-439972506
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50745&attempt_id=7042f4ad-c3dc-4ebd-a8b7-31efad81dce1)

Attempted: hpx

Partial log (click to expand)
```
[ 57%] Linking CXX executable ../../bin/wait_composition
[ 57%] Built target wait_composition_exe
Scanning dependencies of target vector_zip_dotproduct_exe
[ 57%] Building CXX object examples/quickstart/CMakeFiles/vector_zip_dotproduct_exe.dir/vector_zip_dotproduct.cpp.o
[ 57%] Linking CXX executable ../../bin/zerocopy_rdma
[ 57%] Built target zerocopy_rdma_exe
Scanning dependencies of target timed_wake_exe
[ 57%] Building CXX object examples/quickstart/CMakeFiles/timed_wake_exe.dir/timed_wake.cpp.o
building of '/nix/store/cvlam8db1r4qz1dgii3mq0pxbafsqxpw-hpx-1.2.0.drv' timed out after 1800 seconds
error: build of '/nix/store/cvlam8db1r4qz1dgii3mq0pxbafsqxpw-hpx-1.2.0.drv' failed
```

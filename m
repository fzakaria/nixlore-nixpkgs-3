From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lammps: update, hoomd-blue, dl_poly: init
Date: Sat, 15 Sep 2018 09:10:09 +0000
Message-ID: <46667.c421543137@nixpkgs.nixlore.dev>
In-Reply-To: <46667@nixpkgs.nixlore.dev>
References: <46667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46667#issuecomment-421543137
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46667&attempt_id=014e0689-aa1c-48b6-88e3-3d99bc2c81f2)

Attempted: python36Packages.hoomd-blue-mpi

The following builds were skipped because they don't evaluate on x86_64-linux: python36Packages.hoomd-blue,

Partial log (click to expand)
```
        316 - mpcd-core-streaming_method (SEGFAULT)
        317 - mpcd-core-cell_communicator-mpi (SEGFAULT)
        318 - mpcd-core-cell_list-mpi (SEGFAULT)
        319 - mpcd-core-cell_thermo_compute-mpi (SEGFAULT)
        320 - example_plugin-test_example.py-cpu (Failed)
        321 - example_plugin-test_example.py-mpi-cpu (SEGFAULT)
Errors while running CTest
make: *** [Makefile:98: test] Error 8
builder for '/nix/store/1l864gdq3xbidfwm0jvfh6851jw5aicl-hoomd-blue-2.3.4.drv' failed with exit code 2
error: build of '/nix/store/1l864gdq3xbidfwm0jvfh6851jw5aicl-hoomd-blue-2.3.4.drv' failed
```

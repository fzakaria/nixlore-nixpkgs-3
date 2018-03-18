From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigen: 3.3.3 -> 3.3.4
Date: Sun, 18 Mar 2018 08:04:38 +0000
Message-ID: <37279.c373979879@nixpkgs.nixlore.dev>
In-Reply-To: <37279@nixpkgs.nixlore.dev>
References: <37279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37279#issuecomment-373979879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37279&attempt_id=dd8f9307-74a0-4d68-8e9c-8d8bd776d760)

Attempted: eigen3_3

Partial log (click to expand)
```
  /nix/store/1wnx4f5xvls3l5hfckdan4b5761hw39r-cmake-3.10.2/share/cmake-3.10/Modules/FindMPI.cmake:1167 (_MPI_check_lang_works)
  cmake/FindPASTIX.cmake:235 (find_package)
  test/CMakeLists.txt:83 (find_package)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-eigen-3.3.4.drv-0/eigen-eigen-5a0156e40feb/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-eigen-3.3.4.drv-0/eigen-eigen-5a0156e40feb/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/q4alvpagx5q4h35ak5idzaya9c37d61r-eigen-3.3.4.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/q4alvpagx5q4h35ak5idzaya9c37d61r-eigen-3.3.4.drv' failed
```

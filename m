From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceres-solver: 1.12.0 -> 1.14.0
Date: Sun, 08 Apr 2018 04:45:49 +0000
Message-ID: <38596.c379520007@nixpkgs.nixlore.dev>
In-Reply-To: <38596@nixpkgs.nixlore.dev>
References: <38596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38596#issuecomment-379520007
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38596&attempt_id=d9c847c2-fd23-4abc-b9fe-d425a843a86a)

Attempted: ceres-solver

Partial log (click to expand)
```
-- Found Eigen version 3.2.10: /nix/store/c14mz1w79ldz5dfayxc3ribmkg4yycqz-eigen-3.2.10/include/eigen3
CMake Error at CMakeLists.txt:225 (message):
  -- Ceres requires Eigen version >= 3.3.4 on aarch64.  Detected version of
  Eigen is: 3.2.10.


-- Configuring incomplete, errors occurred!
See also "/build/ceres-solver-1.14.0/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/ykm2vlhs86n0ypaaak0w6jjc3sdbygis-ceres-solver-1.14.0.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/ykm2vlhs86n0ypaaak0w6jjc3sdbygis-ceres-solver-1.14.0.drv' failed
```

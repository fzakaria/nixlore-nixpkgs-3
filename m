From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmvs: build with CGAL 4.12
Date: Fri, 29 Jun 2018 02:30:56 +0000
Message-ID: <42590.c401229228@nixpkgs.nixlore.dev>
In-Reply-To: <42590@nixpkgs.nixlore.dev>
References: <42590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42590#issuecomment-401229228
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42590&attempt_id=03f1ffbb-0c85-4255-bb4b-105abadc1f4a)

Attempted: openmvs

Partial log (click to expand)
```
CMake Error at CMakeLists.txt:225 (message):
  -- Ceres requires Eigen version >= 3.3.4 on aarch64.  Detected version of
  Eigen is: 3.2.10.


-- Configuring incomplete, errors occurred!
See also "/build/ceres-solver-1.14.0/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/iwdvmnaypnap3pl3rq07fx434mz8wl9f-ceres-solver-1.14.0.drv' failed with exit code 1
cannot build derivation '/nix/store/fjgvsdmjxqhs6karf4rydx9jy9i5q4hx-openmvs-unstable-2018-05-26.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fjgvsdmjxqhs6karf4rydx9jy9i5q4hx-openmvs-unstable-2018-05-26.drv' failed
```

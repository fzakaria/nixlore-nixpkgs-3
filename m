From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceres-solver: fix darwin build
Date: Thu, 13 Sep 2018 21:05:54 +0000
Message-ID: <46626.c421153107@nixpkgs.nixlore.dev>
In-Reply-To: <46626@nixpkgs.nixlore.dev>
References: <46626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46626#issuecomment-421153107
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46626&attempt_id=ceb27b8e-8ae0-49df-a6f6-49b8fc465537)

Attempted: ceres-solver

Partial log (click to expand)
```
-- Found Eigen version 3.2.10: /nix/store/ark1wnkz68pllpxgmxrkmr7azzwj0947-eigen-3.2.10/include/eigen3
CMake Error at CMakeLists.txt:225 (message):
  -- Ceres requires Eigen version >= 3.3.4 on aarch64.  Detected version of
  Eigen is: 3.2.10.


-- Configuring incomplete, errors occurred!
See also "/build/ceres-solver-1.14.0/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/99i998dz0hpsjpzxbrb9k7w3k07qyaxb-ceres-solver-1.14.0.drv' failed with exit code 1
error: build of '/nix/store/99i998dz0hpsjpzxbrb9k7w3k07qyaxb-ceres-solver-1.14.0.drv' failed
```

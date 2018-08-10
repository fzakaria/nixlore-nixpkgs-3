From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gildas: 20180601_a -> 20180701_a
Date: Fri, 10 Aug 2018 10:01:24 +0000
Message-ID: <42885.c412037846@nixpkgs.nixlore.dev>
In-Reply-To: <42885@nixpkgs.nixlore.dev>
References: <42885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42885#issuecomment-412037846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42885&attempt_id=da43a021-177b-49ef-8567-53411b5e43e2)

Attempted: gildas

Partial log (click to expand)
```
f951: Warning: command line option '-Wformat=1' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-Wformat-security' is valid for C/C++/ObjC/ObjC++ but not for Fortran
built/x86_64-linux-gfortran-openmp/calib-engines.f90:586:0:

                          error)

Warning: 'sin' may be used uninitialized in this function [-Wmaybe-uninitialized]
built/x86_64-linux-gfortran-openmp/calib-engines.f90:586:0: Warning: 'cos' may be used uninitialized in this function [-Wmaybe-uninitialized]
building of '/nix/store/cp3w2hlh6dwy0rn35l0q37c2k2qwm1nb-gildas-20180701_a.drv' timed out after 3600 seconds
error: build of '/nix/store/cp3w2hlh6dwy0rn35l0q37c2k2qwm1nb-gildas-20180701_a.drv' failed
```

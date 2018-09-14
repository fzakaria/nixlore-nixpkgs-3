From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lammps: update, hoomd-blue, dl_poly: init
Date: Fri, 14 Sep 2018 22:42:02 +0000
Message-ID: <46667.c421502799@nixpkgs.nixlore.dev>
In-Reply-To: <46667@nixpkgs.nixlore.dev>
References: <46667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46667#issuecomment-421502799
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46667&attempt_id=82f38994-054a-4392-b850-3b0bba9e9cd3)

Attempted: lammps, lammps-mpi, dl-poly-classic-mpi

The following builds were skipped because they don't evaluate on x86_64-linux: pythonPackages36.hoomd-blue, pythonPackages36.hoomd-blue-mpi

Partial log (click to expand)
```
'liblammps_mpi.so' -> '/nix/store/nkyix7zi7y7pckqwkjrc8abj1jlh4j7j-lammps-stable_22Aug2018/lib/liblammps_mpi.so'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nkyix7zi7y7pckqwkjrc8abj1jlh4j7j-lammps-stable_22Aug2018
shrinking /nix/store/nkyix7zi7y7pckqwkjrc8abj1jlh4j7j-lammps-stable_22Aug2018/bin/lmp_mpi
shrinking /nix/store/nkyix7zi7y7pckqwkjrc8abj1jlh4j7j-lammps-stable_22Aug2018/lib/liblammps_mpi.so
shrinking /nix/store/nkyix7zi7y7pckqwkjrc8abj1jlh4j7j-lammps-stable_22Aug2018/lib/liblammps.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nkyix7zi7y7pckqwkjrc8abj1jlh4j7j-lammps-stable_22Aug2018/lib  /nix/store/nkyix7zi7y7pckqwkjrc8abj1jlh4j7j-lammps-stable_22Aug2018/bin
patching script interpreter paths in /nix/store/nkyix7zi7y7pckqwkjrc8abj1jlh4j7j-lammps-stable_22Aug2018
checking for references to /build in /nix/store/nkyix7zi7y7pckqwkjrc8abj1jlh4j7j-lammps-stable_22Aug2018...
```

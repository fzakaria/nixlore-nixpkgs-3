From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lammps: update, hoomd-blue, dl_poly: init
Date: Fri, 14 Sep 2018 23:14:16 +0000
Message-ID: <46667.c421507687@nixpkgs.nixlore.dev>
In-Reply-To: <46667@nixpkgs.nixlore.dev>
References: <46667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46667#issuecomment-421507687
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46667&attempt_id=b7056baa-46f1-42f0-bbdd-07ad01866901)

Attempted: lammps

The following builds were skipped because they don't evaluate on aarch64-linux: lammps-mpi, dl-poly-classic-mpi, pythonPackages36.hoomd-blue, pythonPackages36.hoomd-blue-mpi

Partial log (click to expand)
```
'liblammps_serial.so' -> '/nix/store/i6qv9rmbqbykr7hb7cb6q4i06fh8gam8-lammps-stable_22Aug2018/lib/liblammps_serial.so'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i6qv9rmbqbykr7hb7cb6q4i06fh8gam8-lammps-stable_22Aug2018
shrinking /nix/store/i6qv9rmbqbykr7hb7cb6q4i06fh8gam8-lammps-stable_22Aug2018/lib/liblammps_serial.so
shrinking /nix/store/i6qv9rmbqbykr7hb7cb6q4i06fh8gam8-lammps-stable_22Aug2018/lib/liblammps.so
shrinking /nix/store/i6qv9rmbqbykr7hb7cb6q4i06fh8gam8-lammps-stable_22Aug2018/bin/lmp_serial
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i6qv9rmbqbykr7hb7cb6q4i06fh8gam8-lammps-stable_22Aug2018/lib  /nix/store/i6qv9rmbqbykr7hb7cb6q4i06fh8gam8-lammps-stable_22Aug2018/bin
patching script interpreter paths in /nix/store/i6qv9rmbqbykr7hb7cb6q4i06fh8gam8-lammps-stable_22Aug2018
checking for references to /build in /nix/store/i6qv9rmbqbykr7hb7cb6q4i06fh8gam8-lammps-stable_22Aug2018...
```

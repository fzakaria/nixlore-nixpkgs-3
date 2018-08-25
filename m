From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] material science packages (init and update): lammps, python - ase, pymatgen-lammps, lammps-cython, dftfit
Date: Sat, 25 Aug 2018 17:02:30 +0000
Message-ID: <44752.c415982981@nixpkgs.nixlore.dev>
In-Reply-To: <44752@nixpkgs.nixlore.dev>
References: <44752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44752#issuecomment-415982981
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44752&attempt_id=04786c59-eb23-4d78-ba96-a99f33068103)

Attempted: python.pkgs.docutils, python3.pkgs.docutils, python.pkgs.pathlib, python.pkgs.statistics, python3.pkgs.statistics

The following builds were skipped because they don't evaluate on x86_64-linux: python3.pkgs.pathlib

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vpzj92prvc02xwywjhdk1ph6yplbpn7x-python3.6-statistics-1.0.3.5
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vpzj92prvc02xwywjhdk1ph6yplbpn7x-python3.6-statistics-1.0.3.5/lib
patching script interpreter paths in /nix/store/vpzj92prvc02xwywjhdk1ph6yplbpn7x-python3.6-statistics-1.0.3.5
checking for references to /build in /nix/store/vpzj92prvc02xwywjhdk1ph6yplbpn7x-python3.6-statistics-1.0.3.5...
/nix/store/fmnc9rp2w55kbz50mnq4fc0y4a374fdj-python2.7-docutils-0.14
/nix/store/pzvnw72cgd57jmrnr3wqc18g6kd23505-python3.6-docutils-0.14
/nix/store/a87kmswkjp2xdgwdhwrgnc2j1n88rvfa-python2.7-pathlib-1.0.1
/nix/store/m30mzqi3n90l824slsrsq410dirclsz1-python2.7-statistics-1.0.3.5
/nix/store/vpzj92prvc02xwywjhdk1ph6yplbpn7x-python3.6-statistics-1.0.3.5
```

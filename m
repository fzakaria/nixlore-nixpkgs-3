From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] material science packages (init and update): lammps, python - ase, pymatgen-lammps, lammps-cython, dftfit
Date: Sat, 25 Aug 2018 17:06:36 +0000
Message-ID: <44752.c415983259@nixpkgs.nixlore.dev>
In-Reply-To: <44752@nixpkgs.nixlore.dev>
References: <44752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44752#issuecomment-415983259
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44752&attempt_id=501cc838-7d0c-4f47-a49d-45213fc6b4eb)

Attempted: python.pkgs.docutils, python3.pkgs.docutils, python.pkgs.pathlib, python.pkgs.statistics, python3.pkgs.statistics

The following builds were skipped because they don't evaluate on aarch64-linux: python3.pkgs.pathlib

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/fasm895bni2k6zznnjjjy3cj8lppqkkj-python3.6-statistics-1.0.3.5
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fasm895bni2k6zznnjjjy3cj8lppqkkj-python3.6-statistics-1.0.3.5/lib
patching script interpreter paths in /nix/store/fasm895bni2k6zznnjjjy3cj8lppqkkj-python3.6-statistics-1.0.3.5
checking for references to /build in /nix/store/fasm895bni2k6zznnjjjy3cj8lppqkkj-python3.6-statistics-1.0.3.5...
/nix/store/nylbyisf319w0vnvs19idin3xa3i5lvw-python2.7-docutils-0.14
/nix/store/csplvwmqzsl2l60r1pn4b07dx35ly565-python3.6-docutils-0.14
/nix/store/xa1ypps67ivyq2nbf8vfxpm27fis4gc5-python2.7-pathlib-1.0.1
/nix/store/j384d4xxa7wis7yj78710mw98a76xv0x-python2.7-statistics-1.0.3.5
/nix/store/fasm895bni2k6zznnjjjy3cj8lppqkkj-python3.6-statistics-1.0.3.5
```

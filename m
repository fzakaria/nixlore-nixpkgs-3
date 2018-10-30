From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lammps: update, hoomd-blue, dl_poly: init
Date: Tue, 30 Oct 2018 18:57:58 +0000
Message-ID: <46667.c434427684@nixpkgs.nixlore.dev>
In-Reply-To: <46667@nixpkgs.nixlore.dev>
References: <46667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46667#issuecomment-434427684
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46667&attempt_id=6609e345-79fc-47f1-bd32-5b282d87b1ea)

Attempted: lammps

Partial log (click to expand)
```
'liblammps_serial.so' -> '/nix/store/zmi2rjp72dm2g7735a2nfsv6kjh3hrjq-lammps-stable_22Aug2018/lib/liblammps_serial.so'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zmi2rjp72dm2g7735a2nfsv6kjh3hrjq-lammps-stable_22Aug2018
shrinking /nix/store/zmi2rjp72dm2g7735a2nfsv6kjh3hrjq-lammps-stable_22Aug2018/lib/liblammps_serial.so
shrinking /nix/store/zmi2rjp72dm2g7735a2nfsv6kjh3hrjq-lammps-stable_22Aug2018/lib/liblammps.so
shrinking /nix/store/zmi2rjp72dm2g7735a2nfsv6kjh3hrjq-lammps-stable_22Aug2018/bin/lmp_serial
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zmi2rjp72dm2g7735a2nfsv6kjh3hrjq-lammps-stable_22Aug2018/lib  /nix/store/zmi2rjp72dm2g7735a2nfsv6kjh3hrjq-lammps-stable_22Aug2018/bin
patching script interpreter paths in /nix/store/zmi2rjp72dm2g7735a2nfsv6kjh3hrjq-lammps-stable_22Aug2018
checking for references to /build in /nix/store/zmi2rjp72dm2g7735a2nfsv6kjh3hrjq-lammps-stable_22Aug2018...
```

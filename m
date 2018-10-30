From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lammps: update, hoomd-blue, dl_poly: init
Date: Tue, 30 Oct 2018 18:45:43 +0000
Message-ID: <46667.c434423426@nixpkgs.nixlore.dev>
In-Reply-To: <46667@nixpkgs.nixlore.dev>
References: <46667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46667#issuecomment-434423426
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46667&attempt_id=6166e82a-2864-49fd-8fcc-50a4fca7d8b0)

Attempted: lammps

Partial log (click to expand)
```
'liblammps_serial.so' -> '/nix/store/s6wj48aicqr5a1cmnr1chfqp8hbqrf3w-lammps-stable_22Aug2018/lib/liblammps_serial.so'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s6wj48aicqr5a1cmnr1chfqp8hbqrf3w-lammps-stable_22Aug2018
shrinking /nix/store/s6wj48aicqr5a1cmnr1chfqp8hbqrf3w-lammps-stable_22Aug2018/bin/lmp_serial
shrinking /nix/store/s6wj48aicqr5a1cmnr1chfqp8hbqrf3w-lammps-stable_22Aug2018/lib/liblammps_serial.so
shrinking /nix/store/s6wj48aicqr5a1cmnr1chfqp8hbqrf3w-lammps-stable_22Aug2018/lib/liblammps.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s6wj48aicqr5a1cmnr1chfqp8hbqrf3w-lammps-stable_22Aug2018/lib  /nix/store/s6wj48aicqr5a1cmnr1chfqp8hbqrf3w-lammps-stable_22Aug2018/bin
patching script interpreter paths in /nix/store/s6wj48aicqr5a1cmnr1chfqp8hbqrf3w-lammps-stable_22Aug2018
checking for references to /build in /nix/store/s6wj48aicqr5a1cmnr1chfqp8hbqrf3w-lammps-stable_22Aug2018...
```

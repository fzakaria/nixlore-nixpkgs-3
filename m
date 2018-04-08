From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: 1.10.24 -> 1.12.6
Date: Sun, 08 Apr 2018 02:45:57 +0000
Message-ID: <38581.c379515006@nixpkgs.nixlore.dev>
In-Reply-To: <38581@nixpkgs.nixlore.dev>
References: <38581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38581#issuecomment-379515006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38581&attempt_id=ef0fab63-6440-4ddb-8d60-17fe6c0d8a1a)

Attempted: dbus

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/8h536p4s9cnvpcp5av6c7r5j821y0pdg-dbus-1.12.6-lib/lib
patching script interpreter paths in /nix/store/8h536p4s9cnvpcp5av6c7r5j821y0pdg-dbus-1.12.6-lib
checking for references to /build in /nix/store/8h536p4s9cnvpcp5av6c7r5j821y0pdg-dbus-1.12.6-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/fkch3zi2jinkxf44akifqgx360nnh9fi-dbus-1.12.6-doc
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fkch3zi2jinkxf44akifqgx360nnh9fi-dbus-1.12.6-doc
checking for references to /build in /nix/store/fkch3zi2jinkxf44akifqgx360nnh9fi-dbus-1.12.6-doc...
Moving /nix/store/pin15j13czabhrrsi3336q24npsk4l51-dbus-1.12.6/bin/dbus-launch to /nix/store/8h536p4s9cnvpcp5av6c7r5j821y0pdg-dbus-1.12.6-lib/bin/dbus-launch
rmdir: failed to remove '/nix/store/pin15j13czabhrrsi3336q24npsk4l51-dbus-1.12.6/bin': Directory not empty
/nix/store/pin15j13czabhrrsi3336q24npsk4l51-dbus-1.12.6
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: 1.2.2 -> 2.0.0
Date: Fri, 31 Aug 2018 13:03:03 +0000
Message-ID: <45806.c417657152@nixpkgs.nixlore.dev>
In-Reply-To: <45806@nixpkgs.nixlore.dev>
References: <45806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45806#issuecomment-417657152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45806&attempt_id=8dc98185-52c7-4c94-b462-496ce2b74074)

Attempted: opam

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/nssw0a4qbr491p3lf98dz1zgfvv9iffm-opam-2.0.0/lib  /nix/store/nssw0a4qbr491p3lf98dz1zgfvv9iffm-opam-2.0.0/bin
patching script interpreter paths in /nix/store/nssw0a4qbr491p3lf98dz1zgfvv9iffm-opam-2.0.0
checking for references to /build in /nix/store/nssw0a4qbr491p3lf98dz1zgfvv9iffm-opam-2.0.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/5pbc9503cpah61nfs17sdv3bdp2hi7hk-opam-2.0.0-installer
shrinking /nix/store/5pbc9503cpah61nfs17sdv3bdp2hi7hk-opam-2.0.0-installer/bin/opam-installer
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5pbc9503cpah61nfs17sdv3bdp2hi7hk-opam-2.0.0-installer/lib  /nix/store/5pbc9503cpah61nfs17sdv3bdp2hi7hk-opam-2.0.0-installer/bin
patching script interpreter paths in /nix/store/5pbc9503cpah61nfs17sdv3bdp2hi7hk-opam-2.0.0-installer
checking for references to /build in /nix/store/5pbc9503cpah61nfs17sdv3bdp2hi7hk-opam-2.0.0-installer...
/nix/store/nssw0a4qbr491p3lf98dz1zgfvv9iffm-opam-2.0.0
```

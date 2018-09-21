From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mesa: 18.1.8 -> 18.2.1
Date: Fri, 21 Sep 2018 19:27:16 +0000
Message-ID: <47147.c423646360@nixpkgs.nixlore.dev>
In-Reply-To: <47147@nixpkgs.nixlore.dev>
References: <47147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47147#issuecomment-423646360
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47147&attempt_id=fef0b20d-defb-4fcb-a65a-36c361e5050f)

Attempted: mesa

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/nc3cv4anl04s7b4mhxazs490g3yhb41w-mesa-noglu-18.2.1-drivers/lib
patching script interpreter paths in /nix/store/nc3cv4anl04s7b4mhxazs490g3yhb41w-mesa-noglu-18.2.1-drivers
checking for references to /build in /nix/store/nc3cv4anl04s7b4mhxazs490g3yhb41w-mesa-noglu-18.2.1-drivers...
shrinking RPATHs of ELF executables and libraries in /nix/store/qxviwph890byb837jlazambxzzlsziw5-mesa-noglu-18.2.1-osmesa
shrinking /nix/store/qxviwph890byb837jlazambxzzlsziw5-mesa-noglu-18.2.1-osmesa/lib/libOSMesa.so.8.0.0
strip is /nix/store/842p712rvbhidp5bzvd5q9dkjpxrnhid-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qxviwph890byb837jlazambxzzlsziw5-mesa-noglu-18.2.1-osmesa/lib
patching script interpreter paths in /nix/store/qxviwph890byb837jlazambxzzlsziw5-mesa-noglu-18.2.1-osmesa
checking for references to /build in /nix/store/qxviwph890byb837jlazambxzzlsziw5-mesa-noglu-18.2.1-osmesa...
/nix/store/jnr3ammh7d7c1fghanxnhijq5jnxabfz-mesa-noglu-18.2.1
```

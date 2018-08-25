From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: remove darwin-specific derivations
Date: Sat, 25 Aug 2018 21:48:00 +0000
Message-ID: <45635.c415998668@nixpkgs.nixlore.dev>
In-Reply-To: <45635@nixpkgs.nixlore.dev>
References: <45635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45635#issuecomment-415998668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45635&attempt_id=1d44eba5-9ed1-4826-ac2a-fd15c1d26697)

Attempted: mesa

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/bl00x85wzjynyj87zsj0jsjs3grd75vn-mesa-noglu-18.1.5-drivers/lib
patching script interpreter paths in /nix/store/bl00x85wzjynyj87zsj0jsjs3grd75vn-mesa-noglu-18.1.5-drivers
checking for references to /build in /nix/store/bl00x85wzjynyj87zsj0jsjs3grd75vn-mesa-noglu-18.1.5-drivers...
shrinking RPATHs of ELF executables and libraries in /nix/store/cha81vqg85ra001y174v2bbz5gbqic88-mesa-noglu-18.1.5-osmesa
shrinking /nix/store/cha81vqg85ra001y174v2bbz5gbqic88-mesa-noglu-18.1.5-osmesa/lib/libOSMesa.so.8.0.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cha81vqg85ra001y174v2bbz5gbqic88-mesa-noglu-18.1.5-osmesa/lib
patching script interpreter paths in /nix/store/cha81vqg85ra001y174v2bbz5gbqic88-mesa-noglu-18.1.5-osmesa
checking for references to /build in /nix/store/cha81vqg85ra001y174v2bbz5gbqic88-mesa-noglu-18.1.5-osmesa...
/nix/store/v5rad2867nb2n7ayk4k5r45d3qf9ag10-mesa-noglu-18.1.5
```

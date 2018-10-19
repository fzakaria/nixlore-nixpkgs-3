From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusb-compat: 0.1.5 -> 0.1.7 && change libusb source to GitHub
Date: Fri, 19 Oct 2018 09:22:57 +0000
Message-ID: <48434.c431301634@nixpkgs.nixlore.dev>
In-Reply-To: <48434@nixpkgs.nixlore.dev>
References: <48434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48434#issuecomment-431301634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48434&attempt_id=3ddb49ea-0c5e-4bde-b8a7-5edbef535202)

Attempted: libusb

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/j2zdw7nvnp6igh7nn3viilg6mjddsh3l-libusb-compat-0.1.7/lib
patching script interpreter paths in /nix/store/j2zdw7nvnp6igh7nn3viilg6mjddsh3l-libusb-compat-0.1.7
checking for references to /build in /nix/store/j2zdw7nvnp6igh7nn3viilg6mjddsh3l-libusb-compat-0.1.7...
shrinking RPATHs of ELF executables and libraries in /nix/store/pn48p4ha3j7iry0n468f50jjxjdig27h-libusb-compat-0.1.7-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pn48p4ha3j7iry0n468f50jjxjdig27h-libusb-compat-0.1.7-dev/lib  /nix/store/pn48p4ha3j7iry0n468f50jjxjdig27h-libusb-compat-0.1.7-dev/bin
patching script interpreter paths in /nix/store/pn48p4ha3j7iry0n468f50jjxjdig27h-libusb-compat-0.1.7-dev
/nix/store/pn48p4ha3j7iry0n468f50jjxjdig27h-libusb-compat-0.1.7-dev/bin/libusb-config: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/pn48p4ha3j7iry0n468f50jjxjdig27h-libusb-compat-0.1.7-dev...
/nix/store/j2zdw7nvnp6igh7nn3viilg6mjddsh3l-libusb-compat-0.1.7
```

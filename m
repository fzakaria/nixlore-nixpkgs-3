From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusb1: 1.0.21 -> 1.0.22
Date: Mon, 26 Mar 2018 01:13:30 +0000
Message-ID: <37824.c376020128@nixpkgs.nixlore.dev>
In-Reply-To: <37824@nixpkgs.nixlore.dev>
References: <37824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37824#issuecomment-376020128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37824&attempt_id=0b645874-6ad7-4fd0-b856-0e359b886f82)

Attempted: libusb1

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lxn51gam8irnj8qj4bb07bkan51gzdwf-libusb-1.0.22/lib
patching script interpreter paths in /nix/store/lxn51gam8irnj8qj4bb07bkan51gzdwf-libusb-1.0.22
checking for references to /build in /nix/store/lxn51gam8irnj8qj4bb07bkan51gzdwf-libusb-1.0.22...
shrinking RPATHs of ELF executables and libraries in /nix/store/n2y7x20ar50pahlddn08gjngv05swl65-libusb-1.0.22-dev
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n2y7x20ar50pahlddn08gjngv05swl65-libusb-1.0.22-dev/lib
patching script interpreter paths in /nix/store/n2y7x20ar50pahlddn08gjngv05swl65-libusb-1.0.22-dev
checking for references to /build in /nix/store/n2y7x20ar50pahlddn08gjngv05swl65-libusb-1.0.22-dev...
/nix/store/lxn51gam8irnj8qj4bb07bkan51gzdwf-libusb-1.0.22
```

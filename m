From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusb-compat: 0.1.5 -> 0.1.7 && change libusb source to GitHub
Date: Mon, 15 Oct 2018 06:19:18 +0000
Message-ID: <48434.c429721530@nixpkgs.nixlore.dev>
In-Reply-To: <48434@nixpkgs.nixlore.dev>
References: <48434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48434#issuecomment-429721530
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48434&attempt_id=20ab76c8-32db-49dd-8473-cfd748fad9d0)

Attempted: libusb, libusb1

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/3gqlnvl7gppp2xj73hd7pah8x8wljxxj-libusb-compat-0.1.7
checking for references to /build in /nix/store/3gqlnvl7gppp2xj73hd7pah8x8wljxxj-libusb-compat-0.1.7...
shrinking RPATHs of ELF executables and libraries in /nix/store/8ckxhdcm43a3rzcl4wq2rv7ddydfl83r-libusb-compat-0.1.7-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8ckxhdcm43a3rzcl4wq2rv7ddydfl83r-libusb-compat-0.1.7-dev/lib  /nix/store/8ckxhdcm43a3rzcl4wq2rv7ddydfl83r-libusb-compat-0.1.7-dev/bin
patching script interpreter paths in /nix/store/8ckxhdcm43a3rzcl4wq2rv7ddydfl83r-libusb-compat-0.1.7-dev
/nix/store/8ckxhdcm43a3rzcl4wq2rv7ddydfl83r-libusb-compat-0.1.7-dev/bin/libusb-config: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/8ckxhdcm43a3rzcl4wq2rv7ddydfl83r-libusb-compat-0.1.7-dev...
/nix/store/3gqlnvl7gppp2xj73hd7pah8x8wljxxj-libusb-compat-0.1.7
/nix/store/889agdq681fspyrih78lmyy8anlf14la-libusb-1.0.22
```

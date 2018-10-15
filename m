From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusb-compat: 0.1.5 -> 0.1.7 && change libusb source to GitHub
Date: Mon, 15 Oct 2018 06:18:25 +0000
Message-ID: <48434.c429721393@nixpkgs.nixlore.dev>
In-Reply-To: <48434@nixpkgs.nixlore.dev>
References: <48434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48434#issuecomment-429721393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48434&attempt_id=a16005f2-50b2-492e-8762-e8ae7cd2e212)

Attempted: libusb, libusb1

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/22amby0m2s4xih3qyn2sfgwyq2k92zpn-libusb-compat-0.1.7
checking for references to /build in /nix/store/22amby0m2s4xih3qyn2sfgwyq2k92zpn-libusb-compat-0.1.7...
shrinking RPATHs of ELF executables and libraries in /nix/store/8l4ns0icf5ndqjr3zmc16b9df49zq7ii-libusb-compat-0.1.7-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8l4ns0icf5ndqjr3zmc16b9df49zq7ii-libusb-compat-0.1.7-dev/lib  /nix/store/8l4ns0icf5ndqjr3zmc16b9df49zq7ii-libusb-compat-0.1.7-dev/bin
patching script interpreter paths in /nix/store/8l4ns0icf5ndqjr3zmc16b9df49zq7ii-libusb-compat-0.1.7-dev
/nix/store/8l4ns0icf5ndqjr3zmc16b9df49zq7ii-libusb-compat-0.1.7-dev/bin/libusb-config: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/8l4ns0icf5ndqjr3zmc16b9df49zq7ii-libusb-compat-0.1.7-dev...
/nix/store/22amby0m2s4xih3qyn2sfgwyq2k92zpn-libusb-compat-0.1.7
/nix/store/1s6jqxqgldwn46x3v89l2zkx6fmnrllh-libusb-1.0.22
```

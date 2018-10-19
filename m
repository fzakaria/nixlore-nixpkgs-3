From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusb-compat: 0.1.5 -> 0.1.7 && change libusb source to GitHub
Date: Fri, 19 Oct 2018 09:22:58 +0000
Message-ID: <48434.c431301638@nixpkgs.nixlore.dev>
In-Reply-To: <48434@nixpkgs.nixlore.dev>
References: <48434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48434#issuecomment-431301638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48434&attempt_id=6486a52c-eab7-4f05-9463-1220e501c35b)

Attempted: libusb

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/y2ksj9ga0yk42gq6xy7rm5ks2j8kyf1p-libusb-compat-0.1.7/lib
patching script interpreter paths in /nix/store/y2ksj9ga0yk42gq6xy7rm5ks2j8kyf1p-libusb-compat-0.1.7
checking for references to /build in /nix/store/y2ksj9ga0yk42gq6xy7rm5ks2j8kyf1p-libusb-compat-0.1.7...
shrinking RPATHs of ELF executables and libraries in /nix/store/n1glr2n5flw3fgq1h650wiq95fdk990m-libusb-compat-0.1.7-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n1glr2n5flw3fgq1h650wiq95fdk990m-libusb-compat-0.1.7-dev/lib  /nix/store/n1glr2n5flw3fgq1h650wiq95fdk990m-libusb-compat-0.1.7-dev/bin
patching script interpreter paths in /nix/store/n1glr2n5flw3fgq1h650wiq95fdk990m-libusb-compat-0.1.7-dev
/nix/store/n1glr2n5flw3fgq1h650wiq95fdk990m-libusb-compat-0.1.7-dev/bin/libusb-config: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/n1glr2n5flw3fgq1h650wiq95fdk990m-libusb-compat-0.1.7-dev...
/nix/store/y2ksj9ga0yk42gq6xy7rm5ks2j8kyf1p-libusb-compat-0.1.7
```

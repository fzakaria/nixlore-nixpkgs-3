From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openh264: 1.7.0 -> 1.8.0
Date: Wed, 31 Oct 2018 19:27:58 +0000
Message-ID: <49544.c434817266@nixpkgs.nixlore.dev>
In-Reply-To: <49544@nixpkgs.nixlore.dev>
References: <49544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49544#issuecomment-434817266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49544&attempt_id=643238b5-0604-42e9-bed0-4fa69660e730)

Attempted: openh264

Partial log (click to expand)
```
mkdir -p /nix/store/igfq6l8snvi2gzrr2x0zvrjz1iln9v5q-openh264-1.8.0/lib/pkgconfig
install -m 644 openh264.pc /nix/store/igfq6l8snvi2gzrr2x0zvrjz1iln9v5q-openh264-1.8.0/lib/pkgconfig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/igfq6l8snvi2gzrr2x0zvrjz1iln9v5q-openh264-1.8.0
shrinking /nix/store/igfq6l8snvi2gzrr2x0zvrjz1iln9v5q-openh264-1.8.0/lib/libopenh264.so.1.8.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/igfq6l8snvi2gzrr2x0zvrjz1iln9v5q-openh264-1.8.0/lib
patching script interpreter paths in /nix/store/igfq6l8snvi2gzrr2x0zvrjz1iln9v5q-openh264-1.8.0
checking for references to /build in /nix/store/igfq6l8snvi2gzrr2x0zvrjz1iln9v5q-openh264-1.8.0...
/nix/store/igfq6l8snvi2gzrr2x0zvrjz1iln9v5q-openh264-1.8.0
```

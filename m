From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusb1: 1.0.21 -> 1.0.22
Date: Mon, 26 Mar 2018 02:31:17 +0000
Message-ID: <37824.c376029315@nixpkgs.nixlore.dev>
In-Reply-To: <37824@nixpkgs.nixlore.dev>
References: <37824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37824#issuecomment-376029315
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37824&attempt_id=cafe4cd9-9a1a-4b83-878b-93ecd22ccc40)

Attempted: libusb1

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zd1v0gx800glyrx97rhr398v8c8kj87m-libusb-1.0.22/lib
patching script interpreter paths in /nix/store/zd1v0gx800glyrx97rhr398v8c8kj87m-libusb-1.0.22
checking for references to /build in /nix/store/zd1v0gx800glyrx97rhr398v8c8kj87m-libusb-1.0.22...
shrinking RPATHs of ELF executables and libraries in /nix/store/cawr9lkhw5hgsbzv12axf1knw8l47ibi-libusb-1.0.22-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cawr9lkhw5hgsbzv12axf1knw8l47ibi-libusb-1.0.22-dev/lib
patching script interpreter paths in /nix/store/cawr9lkhw5hgsbzv12axf1knw8l47ibi-libusb-1.0.22-dev
checking for references to /build in /nix/store/cawr9lkhw5hgsbzv12axf1knw8l47ibi-libusb-1.0.22-dev...
/nix/store/zd1v0gx800glyrx97rhr398v8c8kj87m-libusb-1.0.22
```

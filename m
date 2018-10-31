From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openh264: 1.7.0 -> 1.8.0
Date: Wed, 31 Oct 2018 19:29:21 +0000
Message-ID: <49544.c434817678@nixpkgs.nixlore.dev>
In-Reply-To: <49544@nixpkgs.nixlore.dev>
References: <49544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49544#issuecomment-434817678
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49544&attempt_id=1ffe2f11-44a4-43d6-8430-a5034403550d)

Attempted: openh264

Partial log (click to expand)
```
mkdir -p /nix/store/zd9z3mi806r3mrj8yyvyfsgan3mqvlsi-openh264-1.8.0/lib/pkgconfig
install -m 644 openh264.pc /nix/store/zd9z3mi806r3mrj8yyvyfsgan3mqvlsi-openh264-1.8.0/lib/pkgconfig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zd9z3mi806r3mrj8yyvyfsgan3mqvlsi-openh264-1.8.0
shrinking /nix/store/zd9z3mi806r3mrj8yyvyfsgan3mqvlsi-openh264-1.8.0/lib/libopenh264.so.1.8.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zd9z3mi806r3mrj8yyvyfsgan3mqvlsi-openh264-1.8.0/lib
patching script interpreter paths in /nix/store/zd9z3mi806r3mrj8yyvyfsgan3mqvlsi-openh264-1.8.0
checking for references to /build in /nix/store/zd9z3mi806r3mrj8yyvyfsgan3mqvlsi-openh264-1.8.0...
/nix/store/zd9z3mi806r3mrj8yyvyfsgan3mqvlsi-openh264-1.8.0
```

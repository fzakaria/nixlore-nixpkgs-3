From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 18.2.5 -> 18.2.6
Date: Wed, 28 Nov 2018 21:38:11 +0000
Message-ID: <51190.c442614080@nixpkgs.nixlore.dev>
In-Reply-To: <51190@nixpkgs.nixlore.dev>
References: <51190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51190#issuecomment-442614080
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51190&attempt_id=435ce7d8-b68a-41b0-a1c5-12e55085ecf4)

Attempted: mesa

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/15viqwivmvxvmxdpwdbpwv5giq49sk3x-mesa-noglu-18.2.6-drivers/lib
patching script interpreter paths in /nix/store/15viqwivmvxvmxdpwdbpwv5giq49sk3x-mesa-noglu-18.2.6-drivers
checking for references to /build/ in /nix/store/15viqwivmvxvmxdpwdbpwv5giq49sk3x-mesa-noglu-18.2.6-drivers...
shrinking RPATHs of ELF executables and libraries in /nix/store/5h48i7v3p0id9sr0lz87hmdjsi94hm8c-mesa-noglu-18.2.6-osmesa
shrinking /nix/store/5h48i7v3p0id9sr0lz87hmdjsi94hm8c-mesa-noglu-18.2.6-osmesa/lib/libOSMesa.so.8.0.0
strip is /nix/store/6yjvaipy9zffribmc4l13c7i8k19ama5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5h48i7v3p0id9sr0lz87hmdjsi94hm8c-mesa-noglu-18.2.6-osmesa/lib
patching script interpreter paths in /nix/store/5h48i7v3p0id9sr0lz87hmdjsi94hm8c-mesa-noglu-18.2.6-osmesa
checking for references to /build/ in /nix/store/5h48i7v3p0id9sr0lz87hmdjsi94hm8c-mesa-noglu-18.2.6-osmesa...
/nix/store/r7ik6qp1n3xbkd4b7q57qldaz4i5warq-mesa-noglu-18.2.6
```

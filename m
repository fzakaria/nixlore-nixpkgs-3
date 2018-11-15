From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 18.2.4 -> 18.2.5
Date: Thu, 15 Nov 2018 20:01:10 +0000
Message-ID: <50423.c439171280@nixpkgs.nixlore.dev>
In-Reply-To: <50423@nixpkgs.nixlore.dev>
References: <50423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50423#issuecomment-439171280
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50423&attempt_id=3f6d753b-f2d7-464e-9638-ebd9091d5d3c)

Attempted: mesa

Partial log (click to expand)
```
strip is /nix/store/s2azzxwmnjql93c8xwrdhp48xrmki1yz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rxsiq0pm59mvm0150qn3ivaq4mlf2ghw-mesa-noglu-18.2.5-drivers/lib
patching script interpreter paths in /nix/store/rxsiq0pm59mvm0150qn3ivaq4mlf2ghw-mesa-noglu-18.2.5-drivers
checking for references to /build in /nix/store/rxsiq0pm59mvm0150qn3ivaq4mlf2ghw-mesa-noglu-18.2.5-drivers...
shrinking RPATHs of ELF executables and libraries in /nix/store/p80gh9qlzs7izyjz25cvbjxsdwpi6cml-mesa-noglu-18.2.5-osmesa
shrinking /nix/store/p80gh9qlzs7izyjz25cvbjxsdwpi6cml-mesa-noglu-18.2.5-osmesa/lib/libOSMesa.so.8.0.0
strip is /nix/store/s2azzxwmnjql93c8xwrdhp48xrmki1yz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p80gh9qlzs7izyjz25cvbjxsdwpi6cml-mesa-noglu-18.2.5-osmesa/lib
patching script interpreter paths in /nix/store/p80gh9qlzs7izyjz25cvbjxsdwpi6cml-mesa-noglu-18.2.5-osmesa
checking for references to /build in /nix/store/p80gh9qlzs7izyjz25cvbjxsdwpi6cml-mesa-noglu-18.2.5-osmesa...
```

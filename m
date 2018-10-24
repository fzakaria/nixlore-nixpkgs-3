From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 18.2.2 -> 18.2.3
Date: Wed, 24 Oct 2018 13:33:16 +0000
Message-ID: <48733.c432657503@nixpkgs.nixlore.dev>
In-Reply-To: <48733@nixpkgs.nixlore.dev>
References: <48733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48733#issuecomment-432657503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48733&attempt_id=ae140728-dca7-4d01-b044-88200da47824)

Attempted: mesa

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qnv2c3ivpzsv4ln8g7zmkayyc91lv883-mesa-noglu-18.2.3-drivers/lib
patching script interpreter paths in /nix/store/qnv2c3ivpzsv4ln8g7zmkayyc91lv883-mesa-noglu-18.2.3-drivers
checking for references to /build in /nix/store/qnv2c3ivpzsv4ln8g7zmkayyc91lv883-mesa-noglu-18.2.3-drivers...
shrinking RPATHs of ELF executables and libraries in /nix/store/a1hpzpcbbfwjczsr197r2p7q8dpgvl7a-mesa-noglu-18.2.3-osmesa
shrinking /nix/store/a1hpzpcbbfwjczsr197r2p7q8dpgvl7a-mesa-noglu-18.2.3-osmesa/lib/libOSMesa.so.8.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a1hpzpcbbfwjczsr197r2p7q8dpgvl7a-mesa-noglu-18.2.3-osmesa/lib
patching script interpreter paths in /nix/store/a1hpzpcbbfwjczsr197r2p7q8dpgvl7a-mesa-noglu-18.2.3-osmesa
checking for references to /build in /nix/store/a1hpzpcbbfwjczsr197r2p7q8dpgvl7a-mesa-noglu-18.2.3-osmesa...
```

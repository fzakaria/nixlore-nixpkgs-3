From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pamixer: 1.3 -> 1.3.1
Date: Wed, 28 Feb 2018 10:49:30 +0000
Message-ID: <35949.c369201823@nixpkgs.nixlore.dev>
In-Reply-To: <35949@nixpkgs.nixlore.dev>
References: <35949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35949#issuecomment-369201823
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35949&attempt_id=bea1f2fa-43ed-4b40-930c-3c11665d40bb)

Partial log (click to expand)
```
g++ --std=c++11 -Wall -Werror -Wextra -pedantic    pulseaudio.o device.o pamixer.o callbacks.o  -lpulse -lboost_program_options -o pamixer
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s29rpr2dxjnz6dhfqc472q6x2f0ms1dd-pamixer-1.3.1
shrinking /nix/store/s29rpr2dxjnz6dhfqc472q6x2f0ms1dd-pamixer-1.3.1/bin/pamixer
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s29rpr2dxjnz6dhfqc472q6x2f0ms1dd-pamixer-1.3.1/bin
patching script interpreter paths in /nix/store/s29rpr2dxjnz6dhfqc472q6x2f0ms1dd-pamixer-1.3.1
checking for references to /build in /nix/store/s29rpr2dxjnz6dhfqc472q6x2f0ms1dd-pamixer-1.3.1...
/nix/store/s29rpr2dxjnz6dhfqc472q6x2f0ms1dd-pamixer-1.3.1
```

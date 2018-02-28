From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pamixer: 1.3 -> 1.3.1
Date: Wed, 28 Feb 2018 02:44:38 +0000
Message-ID: <35949.c369102572@nixpkgs.nixlore.dev>
In-Reply-To: <35949@nixpkgs.nixlore.dev>
References: <35949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35949#issuecomment-369102572
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35949&attempt_id=f97283ed-5566-40e1-8de9-ce4a7ad385ce)

Partial log (click to expand)
```
g++ --std=c++11 -Wall -Werror -Wextra -pedantic    pulseaudio.o device.o pamixer.o callbacks.o  -lpulse -lboost_program_options -o pamixer
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8979bf7x9s5dk9la9j1lnnvc8s7dkxim-pamixer-1.3.1
shrinking /nix/store/8979bf7x9s5dk9la9j1lnnvc8s7dkxim-pamixer-1.3.1/bin/pamixer
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8979bf7x9s5dk9la9j1lnnvc8s7dkxim-pamixer-1.3.1/bin 
patching script interpreter paths in /nix/store/8979bf7x9s5dk9la9j1lnnvc8s7dkxim-pamixer-1.3.1
checking for references to /tmp/nix-build-pamixer-1.3.1.drv-0 in /nix/store/8979bf7x9s5dk9la9j1lnnvc8s7dkxim-pamixer-1.3.1...
/nix/store/8979bf7x9s5dk9la9j1lnnvc8s7dkxim-pamixer-1.3.1
```

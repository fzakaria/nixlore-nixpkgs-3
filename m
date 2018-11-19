From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.evdi: 1.5.0.2 -> 1.5.1
Date: Mon, 19 Nov 2018 17:51:00 +0000
Message-ID: <50754.c439982692@nixpkgs.nixlore.dev>
In-Reply-To: <50754@nixpkgs.nixlore.dev>
References: <50754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50754#issuecomment-439982692
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50754&attempt_id=0244b8a9-3709-4557-9e82-e7b1c5e37868)

Attempted: linuxPackages.evdi

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/q31vd7lk1wq7qkd5scdp5rvpm88ip240-evdi-1.5.1
shrinking /nix/store/q31vd7lk1wq7qkd5scdp5rvpm88ip240-evdi-1.5.1/lib/libevdi.so
shrinking /nix/store/q31vd7lk1wq7qkd5scdp5rvpm88ip240-evdi-1.5.1/lib/modules/4.14.81/kernel/drivers/gpu/drm/evdi/evdi.ko
wrong ELF type
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q31vd7lk1wq7qkd5scdp5rvpm88ip240-evdi-1.5.1/lib
patching script interpreter paths in /nix/store/q31vd7lk1wq7qkd5scdp5rvpm88ip240-evdi-1.5.1
checking for references to /build in /nix/store/q31vd7lk1wq7qkd5scdp5rvpm88ip240-evdi-1.5.1...
wrong ELF type
/nix/store/q31vd7lk1wq7qkd5scdp5rvpm88ip240-evdi-1.5.1
```

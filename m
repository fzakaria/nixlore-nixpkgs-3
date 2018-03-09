From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] prepare for a swtich to `libcardiacarrest`
Date: Fri, 09 Mar 2018 15:28:02 +0000
Message-ID: <36657.c371844795@nixpkgs.nixlore.dev>
In-Reply-To: <36657@nixpkgs.nixlore.dev>
References: <36657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36657#issuecomment-371844795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36657&attempt_id=a6c2b458-c934-48ed-a02a-dcb12f8cdb50)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y63r20d3f2m0kz3qxirddibrdppnjrvv-pamixer-1.3.1
shrinking /nix/store/y63r20d3f2m0kz3qxirddibrdppnjrvv-pamixer-1.3.1/bin/pamixer
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/y63r20d3f2m0kz3qxirddibrdppnjrvv-pamixer-1.3.1/bin 
patching script interpreter paths in /nix/store/y63r20d3f2m0kz3qxirddibrdppnjrvv-pamixer-1.3.1
checking for references to /tmp/nix-build-pamixer-1.3.1.drv-0 in /nix/store/y63r20d3f2m0kz3qxirddibrdppnjrvv-pamixer-1.3.1...
/nix/store/w6ypqkla5vlqcvbl9lcf3zbc3198mjpf-apulse-0.1.11
/nix/store/y63r20d3f2m0kz3qxirddibrdppnjrvv-pamixer-1.3.1
```

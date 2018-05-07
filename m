From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pspg: 1.1.0 -> 1.1.1
Date: Mon, 07 May 2018 06:03:01 +0000
Message-ID: <40070.c386965687@nixpkgs.nixlore.dev>
In-Reply-To: <40070@nixpkgs.nixlore.dev>
References: <40070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40070#issuecomment-386965687
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40070&attempt_id=a94c205b-8b55-46a7-b217-686e2bc7e507)

Attempted: pspg

Partial log (click to expand)
```
install flags: install SHELL=/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash PREFIX=/nix/store/g5s0d7h461nd55hnzp5k6v74dlfcz6dh-pspg-1.1.1 PKG_CONFIG=/nix/store/ms8zi9sndgcgvmm07j6v2cknjh8x249j-pkg-config-0.29.2/bin/pkg-config
tools/install.sh bin pspg "/nix/store/g5s0d7h461nd55hnzp5k6v74dlfcz6dh-pspg-1.1.1/bin"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g5s0d7h461nd55hnzp5k6v74dlfcz6dh-pspg-1.1.1
shrinking /nix/store/g5s0d7h461nd55hnzp5k6v74dlfcz6dh-pspg-1.1.1/bin/pspg
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g5s0d7h461nd55hnzp5k6v74dlfcz6dh-pspg-1.1.1/bin
patching script interpreter paths in /nix/store/g5s0d7h461nd55hnzp5k6v74dlfcz6dh-pspg-1.1.1
checking for references to /build in /nix/store/g5s0d7h461nd55hnzp5k6v74dlfcz6dh-pspg-1.1.1...
/nix/store/g5s0d7h461nd55hnzp5k6v74dlfcz6dh-pspg-1.1.1
```

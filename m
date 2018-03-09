From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pig: 0.14.0 -> 0.16.0
Date: Fri, 09 Mar 2018 16:45:39 +0000
Message-ID: <36664.c371868577@nixpkgs.nixlore.dev>
In-Reply-To: <36664@nixpkgs.nixlore.dev>
References: <36664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36664#issuecomment-371868577
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36664&attempt_id=1dd436a1-42a1-46f0-8a05-0b1fa036ad61)

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2rwdm1d2my3v0rwjcfdh6mhpwkiq76qc-pig-0.16.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2rwdm1d2my3v0rwjcfdh6mhpwkiq76qc-pig-0.16.0/lib  /nix/store/2rwdm1d2my3v0rwjcfdh6mhpwkiq76qc-pig-0.16.0/bin 
patching script interpreter paths in /nix/store/2rwdm1d2my3v0rwjcfdh6mhpwkiq76qc-pig-0.16.0
/nix/store/2rwdm1d2my3v0rwjcfdh6mhpwkiq76qc-pig-0.16.0/bin/.pig-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-pig-0.16.0.drv-0 in /nix/store/2rwdm1d2my3v0rwjcfdh6mhpwkiq76qc-pig-0.16.0...
/nix/store/2rwdm1d2my3v0rwjcfdh6mhpwkiq76qc-pig-0.16.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl: 2.9.5-4 -> 2.9.5-5
Date: Sat, 14 Apr 2018 15:01:18 +0000
Message-ID: <38936.c381335074@nixpkgs.nixlore.dev>
In-Reply-To: <38936@nixpkgs.nixlore.dev>
References: <38936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38936#issuecomment-381335074
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38936&attempt_id=2d122586-8490-4e64-b2ab-5d104c1b73d1)

Attempted: testssl

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vsdg1f6cqc97wx3y1n5vwbikyzi84b45-testssl.sh-2.9.5-5
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vsdg1f6cqc97wx3y1n5vwbikyzi84b45-testssl.sh-2.9.5-5/bin 
patching script interpreter paths in /nix/store/vsdg1f6cqc97wx3y1n5vwbikyzi84b45-testssl.sh-2.9.5-5
/nix/store/vsdg1f6cqc97wx3y1n5vwbikyzi84b45-testssl.sh-2.9.5-5/bin/testssl.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/vsdg1f6cqc97wx3y1n5vwbikyzi84b45-testssl.sh-2.9.5-5...
/nix/store/vsdg1f6cqc97wx3y1n5vwbikyzi84b45-testssl.sh-2.9.5-5
```

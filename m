From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl: 2.9.5-4 -> 2.9.5-5
Date: Sat, 14 Apr 2018 18:49:15 +0000
Message-ID: <38936.c381351202@nixpkgs.nixlore.dev>
In-Reply-To: <38936@nixpkgs.nixlore.dev>
References: <38936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38936#issuecomment-381351202
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38936&attempt_id=8f5cf6fe-13ea-4324-98a8-c75b9d783b1d)

Attempted: testssl

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vhdfaxnrwpjl351si1i1hnbyadfddqff-testssl.sh-2.9.5-5
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vhdfaxnrwpjl351si1i1hnbyadfddqff-testssl.sh-2.9.5-5/bin
patching script interpreter paths in /nix/store/vhdfaxnrwpjl351si1i1hnbyadfddqff-testssl.sh-2.9.5-5
/nix/store/vhdfaxnrwpjl351si1i1hnbyadfddqff-testssl.sh-2.9.5-5/bin/.testssl.sh-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/vhdfaxnrwpjl351si1i1hnbyadfddqff-testssl.sh-2.9.5-5...
/nix/store/vhdfaxnrwpjl351si1i1hnbyadfddqff-testssl.sh-2.9.5-5
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visualvm: 1.3.9 -> 1.4
Date: Sat, 21 Apr 2018 19:40:42 +0000
Message-ID: <39095.c383324517@nixpkgs.nixlore.dev>
In-Reply-To: <39095@nixpkgs.nixlore.dev>
References: <39095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39095#issuecomment-383324517
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39095&attempt_id=8ee30e2b-3199-494e-ae9d-b37b149147d9)

Attempted: visualvm

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/c1jvf8kvv725hc2837h5zx6hiar86ppq-visualvm-1.4/bin
patching script interpreter paths in /nix/store/c1jvf8kvv725hc2837h5zx6hiar86ppq-visualvm-1.4
/nix/store/c1jvf8kvv725hc2837h5zx6hiar86ppq-visualvm-1.4/bin/.visualvm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/c1jvf8kvv725hc2837h5zx6hiar86ppq-visualvm-1.4/platform/lib/nbexec: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/c1jvf8kvv725hc2837h5zx6hiar86ppq-visualvm-1.4
```
